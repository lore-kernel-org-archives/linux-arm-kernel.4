Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13658606A6BD
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wy/KKaC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zmg6bs1/+RK37DW9dEAzfJwyWFOKGs71ReOTTHg60/4=; b=wy/KKaC3vhX/nrDKydrMJwbjZe
	T4ADLo0F/FmrrIsed2/VIW4YLZBTPs8IOvzagpogzs+rptCkCjiU172iA4mK/GLx/IYCYKPcPNHE2
	BSXjci5Qo1qzxa6UsDlBM4Hc5r2eOHsNbJ/6X/xxx6ng+4Eyyb1cOL8yRFP/e0CNZ7fMuL1XZArk7
	xSOmjlF2sXrOyeQdoNFBPaTXmYYyr5wd/v4/h5IQd2vWvOjyky0R/gy5Zt6wb61jLF9MP/u2PDMBg
	dXl0ImqXGoJGDU3yS4epun5zfR9VpW8KF9vz/t1DPZWpkaXjW/FyteBfKuwAiaMSylZq4ZfOkt6EV
	vm4m+NYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xde3H-0000000C3r9-0Ajn;
	Wed, 16 Dec 2026 01:43:31 +0000
Received: from exmail3.compal.com ([59.120.207.196] helo=tpecef22.compal.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xde3C-0000000C3qO-2InM;
	Wed, 16 Dec 2026 01:43:29 +0000
X-UUID: 10a52582f8f211f1a87c2323a98e90a4-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.20,REQID:07c6c9d4-42be-4483-b03a-27fa6eaeca03,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:291e20b,CLOUDID:e7370822-7817-45dc-89c5-b0494df2b879,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 10a52582f8f211f1a87c2323a98e90a4-20261216
Received: from sdmg11.sdbg.compal.com [(10.113.168.9)] by tpecef22.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 922042225; Wed, 16 Dec 2026 09:43:17 +0800
X-UUID: 0e72bef0f8f211f1907ca11d1ee29896-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.15,REQID:3da1375d-e0fa-471b-b776-fe6865f624f7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:e276073,CLOUDID:7219db65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,Recheck:0,SF:80|81|82|83|102|110|111|160|836|865|
	888|898,TC:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0e72bef0f8f211f1907ca11d1ee29896-20261216
Received: from sdbmbx12.tpe.compalcomm.com [(10.113.2.136)] by sdmg11.sdbg.compal.com
	(envelope-from <jackbb_wu@compal.com>)
	(Compal Mail Service with TLSv1.2 ECDHE-RSA-AES256-SHA 256/256)
	with ESMTP id 122343797; Wed, 16 Dec 2026 09:43:13 +0800
Received: from SDBMBX13.tpe.compalcomm.com (10.113.2.137) by
 SDBMBX12.tpe.compalcomm.com (10.113.2.136) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA) id 15.2.2562.58;
 Wed, 16 Dec 2026 09:43:10 +0800
Received: from SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207]) by
 SDBMBX13.tpe.compalcomm.com ([fe80::fba0:8cce:ba05:6207%11]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 09:43:10 +0800
From: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
CC: Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg
	<johannes@sipsolutions.net>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Wen-Zhi Huang <wen-zhi.huang@mediatek.com>, Shi-Wei Yeh
	<shi-wei.yeh@mediatek.com>, Minano Tseng <Minano.tseng@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	"Yu. Robert (GSM)" <robert_yu@compal.com>, "Chang. Jeff (GSM)"
	<Jeff_Chang@compal.com>, Eric Dumazet <edumazet@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Topic: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA
 interface
Thread-Index: AQHdjP7O0L7mLAoGwUyljGQZm9ogLQ==
Date: Wed, 16 Dec 2026 01:43:10 +0000
Message-ID: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>,<CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
In-Reply-To: <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30384.003
x-tm-as-result: No-10--6.419900-8.000000
x-tmase-matchedrid: 13nEecSBt9Euv++HU7VXryRFbfQbCufdN0X64jGy2dZa78hB0x+Gafm6
	7EKzKVWWHe/Upp/4ecSMlGEH2R/hVEpkfzSvjFFV0RneM2u5ms8tGfgFYDdbMBxNrvNTirQw+TG
	MHNztwxM+zqi/IYM6BGqzvhVH3bO6fL211YNHjw9zoxCmHXb7+q3ApMcnw0rN7UzgzdW7zuMxGT
	BkKFHFxFkshyj9ICC784mGy1qnm/wB5C7yNiR0FLU8TmAPcrnvqfBR3V0kMFoPm15xyht8lST5U
	3lJ4T8Kzu6zTBXvx+VaOxpgjiWHdfix+FT6Ulfr72P3/h4gq5LLih9+nHaiyDIUDuYYwjCVGXiU
	OQjcNbTVZyW458kXlZ303p7+5LI6y08K7sVpJbI=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--6.419900-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30384.003
x-tm-snts-smtp: 306D08307BB901B89AFBC0B2EB48062DC457CA6698E41121238DB5B44A21FD542000:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_174327_200362_6671FE83 
X-CRM114-Status: GOOD (  14.18  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgODoyMCBQTSBMb2ljIFBvdWxhaW4gPGxvaWMucG91bGFp
bkBvc3MucXVhbGNvbW0uY29tPiB3cm90ZToNCj4gVG9vayBtZSBzb21lIHRpbWUgdG8gcmV2aWV3
IHRoaXMsIGFuZCBvdmVyYWxsIGl0IGxvb2tzIGdvb2QuIE9uZSB0aGluZw0KPiBJJ20gbm90IGVu
dGlyZWx5IHN1cmUgYWJvdXQgaXMgdGhlIG5lZWQgZm9yIHRoZSBpbnRlcm1lZGlhdGUNCj4gY2xk
bWFfaHdfcmVncyB0YWJsZSB0byBzdG9yZSB0aGUgcmVnaXN0ZXIgb2Zmc2V0cywgYnV0IG1heWJl
IHlvdQ0KPiBleHBlY3Qgc29tZSBodyB2YXJpYXRpb24gYXQgc29tZSBwb2ludC4NCj4NCj4gUmV2
aWV3ZWQtYnk6IExvaWMgUG91bGFpbiA8bG9pYy5wb3VsYWluQG9zcy5xdWFsY29tbS5jb20+DQoN
ClRoYW5rcyBhIGxvdCBmb3IgdGFraW5nIHRoZSB0aW1lIHRvIHJldmlldyB0aGlzLg0KDQpZb3Ug
YXJlIHJpZ2h0IHRoYXQgdGhlIHRhYmxlIGlzIG5vdCBzdHJpY3RseSBuZWVkZWQgdG9kYXk6IG9u
bHkgb25lDQpjaGlwIGlzIHN1cHBvcnRlZCwgc28gdGhlcmUgaXMgb25seSBvbmUgc2V0IG9mIG9m
ZnNldHMuIEl0IGNvbWVzIGZyb20gYW4NCmVhcmxpZXIgZGVzaWduIHRoYXQgd2FzIG1lYW50IHRv
IGNvdmVyIG1vcmUgdGhhbiBvbmUgY2hpcC4NCg0KSSB3b3VsZCBwcmVmZXIgdG8ga2VlcCBpdCBm
b3Igbm93LiBJdCBkb2VzIG5vdCBjaGFuZ2UgaG93IHRoZSBkcml2ZXINCmJlaGF2ZXMsIGFuZCBp
dCBrZWVwcyB0aGUgb2Zmc2V0cyBpbiBvbmUgcGxhY2Ugc2hvdWxkIGEgdmFyaWFudCB3aXRoIGEN
CmRpZmZlcmVudCBsYXlvdXQgY29tZSB1cC4gQnV0IGlmIHlvdSB3b3VsZCByYXRoZXIgc2VlIGl0
IHJlbW92ZWQsIHBsZWFzZQ0KbGV0IG1lIGtub3cgYW5kIEkgd2lsbCBkbyB0aGF0IGluIHRoZSBm
b2xsb3ctdXAgc2VyaWVzLg0KDQpUaGFua3MsDQpKYWNrDQogICAg

