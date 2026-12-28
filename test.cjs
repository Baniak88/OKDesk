const assert=require('node:assert/strict'),fs=require('fs')
const elements={}, el=()=>({value:'',children:[],append(x){this.children.push(x)},replaceChildren(){this.children=[]},get childElementCount(){return this.children.length},querySelector(){return {}},lastChild:{},reset(){}})
global.document={querySelector:q=>elements[q]??=el(),createElement:el}
global.localStorage={getItem:()=>null,setItem:(k,v)=>global.saved=JSON.parse(v)}
document.querySelector('#os').options=[{value:'Windows'}]
eval(fs.readFileSync('OKDesk.html','utf8').split('<script>')[1].split('</script>')[0])
const add=()=>elements['#add'].onsubmit({target:elements['#add'],preventDefault(){}})
document.querySelector("#device");document.querySelector("#remote")
elements['#os'].value='Windows';elements['#device'].value='Office';elements['#remote'].value='123 456 789'
add();add();assert.equal(saved.length,1);assert.equal(saved[0].id,'123456789')
elements['#search'].value='linux';elements['#search'].oninput();assert.equal(elements.section.childElementCount,0)
elements['#search'].value='office';elements['#search'].oninput();assert.equal(elements.section.childElementCount,1)
global.confirm=()=>true;elements.section.children[0].lastChild.onclick();assert.equal(saved.length,0)
elements['#file'].onchange({target:{files:[{text:async()=>'[{"id":"123456","name":"ok","os":"Windows"}]'}]}}).then(()=>{assert.equal(saved.length,1);console.log("Passed")})
