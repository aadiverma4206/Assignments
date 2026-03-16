import 'package:flutter/material.dart';

final Map<String, String> stateImages = {
  "c1":
      "https://images.unsplash.com/photo-1630383249896-424e482df921?q=80&w=1200&auto=format&fit=crop", // South Indian (Dosa)

  "c2":
      "https://images.unsplash.com/photo-1601050690597-df0568f70950?q=80&w=1200&auto=format&fit=crop", // North Indian (Thali)

  "c3":
      "https://t4.ftcdn.net/jpg/17/66/55/95/240_F_1766559537_e3G4ibL76Fv9dgeuSrYmubI6rEd9j0NQ.jpg", //punjabi
  "c4":
      "https://t3.ftcdn.net/jpg/18/62/39/82/240_F_1862398284_lAOPHOKCVeZMUqnOUorazHXVXCDyXu3Q.jpg",// gujarati
  "c5":
      "https://images.unsplash.com/photo-1598514983318-2f64f8f4796c?q=80&w=1200&auto=format&fit=crop", // Hydrabadi Indian (Biryani)

  "c6":
      "https://t3.ftcdn.net/jpg/19/17/31/82/240_F_1917318274_0talKOh7tnOiP48Ak8GdgDloDCVkXW5r.jpg",//muglai
  "c7":
      "https://images.unsplash.com/photo-1589308078059-be1415eab4c3?q=80&w=1200&auto=format&fit=crop", // Andaman and Nicobar Islands

  "c8":
      "https://images.unsplash.com/photo-1627894483216-2138af692e32?q=80&w=1200&auto=format&fit=crop", // Andhra Pradesh

  "c9":
      "https://images.unsplash.com/photo-1598514983318-2f64f8f4796c?q=80&w=1200&auto=format&fit=crop", // Arunachal Pradesh

  "c10":
      "https://t4.ftcdn.net/jpg/17/03/62/89/240_F_1703628918_dESjsyaTCWAlYu7qHfZMHbYEzsZbfzzx.jpg",//asam
  "c11":
      "https://images.unsplash.com/photo-1601050690597-df0568f70950?q=80&w=1200&auto=format&fit=crop", // Bihar

  "c12":
      "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?q=80&w=1200&auto=format&fit=crop", // Chandigarh

  "c13":
      "https://t3.ftcdn.net/jpg/17/67/21/88/240_F_1767218867_a3Gw68jxJ9Fkgonvjq2LC8c1d8IvskDt.jpg",//chhattisgarh
  "c14":
      "https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=1200&auto=format&fit=crop", // Dadra and Nagar Haveli and Daman and Diu

  "c15":
      "https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=1200&auto=format&fit=crop", // Delhi

  "c16":
      "https://t4.ftcdn.net/jpg/08/34/72/49/240_F_834724979_kzMEGHBsWRTracAyAMZ0knLcQAHTZ6ME.jpg",//goa
  "c17":
      "https://t4.ftcdn.net/jpg/18/55/24/43/240_F_1855244378_mLBWiDa4XbUYRqfJJN8R9n4g8vZ5laIp.jpg", // Gujarat

  "c18":
      "https://t4.ftcdn.net/jpg/07/94/07/85/240_F_794078541_i0crUpAc42aG9dpxtVrQfXUdYdrAvifo.jpg", // Haryana

  "c19":
      "https://images.unsplash.com/photo-1603262110263-fb0112e7cc33?q=80&w=1200&auto=format&fit=crop", // Himachal Pradesh

  "c20":
      "https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=1200&auto=format&fit=crop", // Jammu and Kashmir

  "c21":
      "https://images.unsplash.com/photo-1570168007204-dfb528c6958f?q=80&w=1200&auto=format&fit=crop", // Jharkhand

  "c22":
      "https://images.unsplash.com/photo-1509023464722-18d996393ca8?q=80&w=1200&auto=format&fit=crop", // Karnataka

  "c23":
      "https://images.unsplash.com/photo-1586511925558-a4c6376fe65f?q=80&w=1200&auto=format&fit=crop", // Kerala

  "c24":
      "https://images.unsplash.com/photo-1581793745862-99fde7fa73d2?q=80&w=1200&auto=format&fit=crop", // Ladakh

  "c25":
      "https://t4.ftcdn.net/jpg/02/10/80/37/240_F_210803786_qXjc6ycwK4hTNV3glV0vNlhHJMpXxdFe.jpg", // Lakshadweep

  "c26":
      "https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?q=80&w=1200&auto=format&fit=crop", // Madhya Pradesh

  "c27":
      "https://images.unsplash.com/photo-1599661046289-e31897846e41?q=80&w=1200&auto=format&fit=crop", // Maharashtra

  "c28":
      "https://t3.ftcdn.net/jpg/12/20/38/64/240_F_1220386494_zmH4PxkdkOAPSQGeMdsKZCPbWY8WeB3V.jpg", // Manipur

  "c29":
      "https://t4.ftcdn.net/jpg/15/76/53/63/240_F_1576536311_wDmKghWc441qPbIESFimDn7lDBKCbvXx.jpg", // Meghalaya

  "c30":
      "https://t4.ftcdn.net/jpg/16/72/68/81/240_F_1672688129_YTDAz6ZD81lzv3y0M1ek4FVowNdb4cMB.jpg", // Mizoram

  "c31":
      "https://t3.ftcdn.net/jpg/05/74/72/14/240_F_574721423_F8L7lQIhTIimYePHiFtqPuzj5TnJEgjH.jpg", // Nagaland

  "c32":
      "https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=1200&auto=format&fit=crop", // Odisha

  "c33":
      "https://t3.ftcdn.net/jpg/11/24/29/12/240_F_1124291201_3JrO03x8OcNuCzkSe6L4CzVH7ie6XsKB.jpg", // Puducherry

  "c34":
      "https://images.unsplash.com/photo-1601050690597-df0568f70950?q=80&w=1200&auto=format&fit=crop", // Punjab

  "c35":
      "https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=1200&auto=format&fit=crop", // Rajasthan

  "c36":
      "https://images.unsplash.com/photo-1598514983318-2f64f8f4796c?q=80&w=1200&auto=format&fit=crop", // Sikkim

  "c37":
      "https://t4.ftcdn.net/jpg/08/52/30/21/240_F_852302108_0QNsp1eGpvvqC4OvTt3WaO5eZcLqemYn.jpg", // Tamil Nadu

  "c38":
      "https://images.unsplash.com/photo-1627894483216-2138af692e32?q=80&w=1200&auto=format&fit=crop", // Telangana

  "c39":
      "https://t3.ftcdn.net/jpg/13/31/95/08/240_F_1331950834_E82UI474AZVAD4jQLChfC6y7qgl7Ncyn.jpg", // Tripura

  "c40":
      "https://images.unsplash.com/photo-1587474260584-136574528ed5?q=80&w=1200&auto=format&fit=crop", // Uttar Pradesh

  "c41":
      "https://images.unsplash.com/photo-1603262110263-fb0112e7cc33?q=80&w=1200&auto=format&fit=crop", // Uttarakhand

  "c42":
      "https://images.unsplash.com/photo-1589308078059-be1415eab4c3?q=80&w=1200&auto=format&fit=crop", // West Bengal
};
