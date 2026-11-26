# **Security Review of**
## Zodiac OZ Governor Module
#### November 2022


### **Zodiac OZ Governor Module /** **November 2022**

###### **Files in scope**

All soldity files in


<u>[https://github.com/gnosis/zodiac-module-oz-](https://github.com/gnosis/zodiac-module-oz-governor/tree/e997d8b8678362d671f47d84052c84d5d7b533d8/contracts)</u>
<u>[governor/tree/e997d8b8678362d671f47d84052c84d5d7b533d8/contracts](https://github.com/gnosis/zodiac-module-oz-governor/tree/e997d8b8678362d671f47d84052c84d5d7b533d8/contracts)</u>

###### **Current status**


All discovered issues have been fixed by the developer. There are no known issues in the relevant
contracts in <u>[https://github.com/gnosis/zodiac-module-oz-](https://github.com/gnosis/zodiac-module-oz-governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts)</u>
<u>[governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts](https://github.com/gnosis/zodiac-module-oz-governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts)</u>


1 G0 GROUP // Zodiac OZ Governor Module / November 2022


##### **Issues**

###### **1. OnlyGovernance modifier doesn’t work disabling some** **configuration methods**

**type: incorrect implementation / severity: medium**


To allow the <mark>avatar</mark> contract to configure the governor contract, it’s necessary to override
<mark>OZGovernorModule._executor</mark> method and return the <mark>avatar</mark> contract.


**status - fixed**


Issue has been fixed and is no longer present in


<u>[https://github.com/gnosis/zodiac-module-oz-](https://github.com/gnosis/zodiac-module-oz-governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts)</u>
<u>[governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts](https://github.com/gnosis/zodiac-module-oz-governor/tree/e8281f03779427cd1716e078b712f42473f36e7c/contracts)</u>


2 G0 GROUP // Zodiac OZ Governor Module / November 2022


