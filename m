Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E47E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RyGTvar1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XQGP89WO;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MBe4xUcK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+WLUB3CV2hylFrAiKJ/P7CJX6nO3xDoXyLI9kZ87wEw=; b=RyGTvar10Iwn0l8II8dIod89JG
	x8OgHpvqh0jwB7EbP4vkrITbeDh+ca1SRsvrmSUgwGDQgRVNRooAhdnM8QeVCwbwTIRjikD1k+cAA
	awGVNQGGLeHSHr6HDeob0ov7XbeEEjiiG2TxxPyUHF3yjhEY3FVmfhlgDt5/Hw7YEmOFqXW3BAtQA
	FtMRABTdCq1fRzTT8i3TgBNhXzTiaUYXs/6oLGtjXE9Hd+hG3R0xALXF+pSqvKvuzm+beZuMZj/rs
	xqGx4h0PQtu3IiJBikJ0nN8oJF46aPfkIZ5wHM70is4FQdg0hyjnCirXqybqXoCUbcelPhN2n2GND
	lijlpLPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBm3-0000000B1oy-3p7K;
	Wed, 09 Dec 2026 07:07:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBm0-0000000B1oa-2yHh;
	Wed, 09 Dec 2026 07:07:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=+WLUB3CV2hylFrAiKJ/P7CJX6nO3xDoXyLI9kZ87wEw=; b=XQGP89WOfyEe3lYnkTW7IGOIyq
	EFmRS88qP6MFeYC7Vj4HpKapMHy/N5vrqdNPknrAVgrwG/gSmEkh8rbXXH8ET/LnEvu72yXBQQ5vj
	TKMoGNCJAIYBMNFhk3fGQiwh/Q4vYy25pqBnFArQ1YTbuXZzMf89CkwUaIG98P3sOGDd7paTQRwUj
	2GrszQ0/Qcp9/9Z86y5/yoUmkRFBaByKG2DWaGxDkB6zUgAVVDjxW/WMyMA1a544fZZdtKRDs13Jp
	gRLaYIJRHog7LGvjXRMxsb2ZP6FwwrOozFtNWDXQJvJiCi7QE6Yr0I/7AWGAETTEFDuz+/8/dv2TT
	UUg2LFpQ==;
Received: from rtits2.realtek.com ([211.75.126.72] helo=rtits2.realtek.com.tw)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBlw-00000000SHZ-1Hzm;
	Wed, 09 Dec 2026 07:07:30 +0000
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B976TuD42550407, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796799989; bh=+WLUB3CV2hylFrAiKJ/P7CJX6nO3xDoXyLI9kZ87wEw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=MBe4xUcKbjvhbqriv2FzeG7xDCBHND09WN+UFBtqAe3dy1WgFWAvFpSccXFZNb7um
	 ImA573Blltm55CtT+LOSxU8do/nAEfb3EHQuMqO3cz+wWoH5CTCFdunOk5/WjLbdM6
	 KLsyKRsSr7oA2wXGUW4N8xjbfOWdMXNs1bywYPGfwYQeWCXHyT/Sr4JABftyNzK3Cp
	 +w5b9X8zH9jofYn7sAVyLDhonbJ1/SU8DkHNgB44ZP39CrBRIuNyF3Go2fbP1Zr2Fa
	 PBRy0hE2ohGI/6G/Z7qoNJB+KaQu9odzl9fki+FOwPnAkS61H7cCTBLUEIqwAVITtz
	 Xs5sJporFE3Nw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B976TuD42550407
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 15:06:29 +0800
From: =?utf-8?B?WXUtQ2h1biBMaW4gW+ael+elkOWQm10=?= <eleanor.lin@realtek.com>
To: Brian Masney <masneyb@kernel.org>
CC: "sboyd@kernel.org" <sboyd@kernel.org>, "bmasney+clk@redhat.com"
	<bmasney+clk@redhat.com>, "jbrunet+clk@baylibre.com"
	<jbrunet+clk@baylibre.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, =?utf-8?B?RWRnYXIgTGVlIFvmnY7mib/oq61d?=
	<cylee12@realtek.com>, "afaerber@suse.com" <afaerber@suse.com>,
	=?utf-8?B?SnlhbiBDaG91IFvlkajoirflrold?= <jyanchou@realtek.com>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
	"linux-realtek-soc@lists.infradead.org"
	<linux-realtek-soc@lists.infradead.org>,
	=?utf-8?B?SmFtZXMgVGFpIFvmiLTlv5fls7Bd?= <james.tai@realtek.com>,
	=?utf-8?B?Q1lfSHVhbmdb6buD6Ymm5pmPXQ==?= <cy.huang@realtek.com>,
	=?utf-8?B?U3RhbmxleSBDaGFuZ1vmmIzogrLlvrdd?= <stanley_chang@realtek.com>
Subject: RE: [PATCH v17 3/9] clk: realtek: Add support for phase locked loops
 (PLLs)
Thread-Topic: [PATCH v17 3/9] clk: realtek: Add support for phase locked loops
 (PLLs)
Thread-Index: AQHde7yKhBWw7KbUc02nmvb3f2F+R7dR/jkAgAJhipA=
Date: Wed, 9 Dec 2026 07:06:28 +0000
Message-ID: <ed0906dacb35469cbbe2e0557ae6321d@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-4-eleanor.lin@realtek.com>
 <179669780802.76296.2831176455316824454.b4-review@b4>
In-Reply-To: <179669780802.76296.2831176455316824454.b4-review@b4>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070729_006424_BF81B693 
X-CRM114-Status: GOOD (  17.02  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQnJpYW4sDQoNCj4gYGBgDQo+ID4gKw0KPiA+ICsjZGVmaW5lIFRJTUVPVVQgNTAwDQo+ID4g
Kw0KPiA+ICtzdGF0aWMgaW5saW5lIHN0cnVjdCBydGtfY2xrX3JlZ21hcF9wbGwgKnRvX3J0a19j
bGtfcmVnbWFwX3BsbChzdHJ1Y3QNCj4gPiArY2xrX2h3ICpodykgew0KPiA+ICsgICAgIHN0cnVj
dCBydGtfY2xrX3JlZ21hcCAqY2xrciA9IHRvX3J0a19jbGtfcmVnbWFwKGh3KTsNCj4gPiArDQo+
ID4gKyAgICAgcmV0dXJuIGNvbnRhaW5lcl9vZihjbGtyLCBzdHJ1Y3QgcnRrX2Nsa19yZWdtYXBf
cGxsLCBjbGtyKTsgfQ0KPiA+ICsNCj4gPiArc3RhdGljIGludCB3YWl0X2ZyZXFfcmVhZHkoc3Ry
dWN0IHJ0a19jbGtfcmVnbWFwX3BsbCAqY2xrcCkgew0KPiA+ICsgICAgIHUzMiBwb2xsdmFsOw0K
PiA+ICsNCj4gPiArICAgICAvKg0KPiA+ICsgICAgICAqIE9wdGlvbmFsIHJlZ2lzdGVyOiByZXR1
cm4gc3VjY2VzcyBpZiBub3QgcHJvdmlkZWQuDQo+ID4gKyAgICAgICovDQo+ID4gKyAgICAgaWYg
KCFjbGtwLT5mcmVxX3JlYWR5X3JlZykNCj4gPiArICAgICAgICAgICAgIHJldHVybiAwOw0KPiA+
ICsNCj4gPiArICAgICByZXR1cm4gcmVnbWFwX3JlYWRfcG9sbF90aW1lb3V0KGNsa3AtPmNsa3Iu
cmVnbWFwLA0KPiBjbGtwLT5mcmVxX3JlYWR5X3JlZywgcG9sbHZhbCwNCj4gPiArICAgICAgICAg
ICAgIChwb2xsdmFsICYgY2xrcC0+ZnJlcV9yZWFkeV9tYXNrKSA9PQ0KPiA+ICsgY2xrcC0+ZnJl
cV9yZWFkeV92YWwsIDEsIFRJTUVPVVQpOw0KPiANCj4gRG8geW91IGtub3cgaG93IGxvbmcgb24g
YXZlcmFnZSBpdCB0YWtlcyBmb3IgdGhpcyB0byBiZWNvbWUgcmVhZHk/DQoNClRoZSBQTEwgdGFr
ZXMgcm91Z2hseSA2MCB+IDE4MCB1cyB0byBiZWNvbWUgcmVhZHkgYWZ0ZXIgYSByYXRlIGNoYW5n
ZSwNCmRlcGVuZGluZyBtYWlubHkgb24gdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFu
ZCBuZXcgZnJlcXVlbmNpZXMuDQoNCj4gVGltZW91dCBpcyA1MDAgdXNlYywgYW5kIHdha2luZyB1
cCBldmVyeSAxIHVzZWMgc2VlbXMgYSBiaXQgYWdyZXNzaXZlLg0KPiBXb3VsZCAxMCB1c2VjIGZv
ciB0aGUgc2xlZXAgd29yaz8NCg0KWWVzLCB3aWxsIGNoYW5nZSBzbGVlcF91cyBmcm9tIDEgdG8g
MTAuDQoNClsuLi5dDQoNCj4gPiArc3RhdGljIGludCBydGtfY2xrX3JlZ21hcF9wbGxfcHJlcGFy
ZShzdHJ1Y3QgY2xrX2h3ICpodykgew0KPiA+ICsgICAgIHN0cnVjdCBydGtfY2xrX3JlZ21hcF9w
bGwgKmNsa3AgPSB0b19ydGtfY2xrX3JlZ21hcF9wbGwoaHcpOw0KPiA+ICsgICAgIGludCByZXQ7
DQo+ID4gKw0KPiA+ICsgICAgIGlmICghY2xrcC0+c2VxX3Bvd2VyX29uKQ0KPiA+ICsgICAgICAg
ICAgICAgcmV0dXJuIDA7DQo+ID4gKw0KPiA+ICsgICAgIGlmIChpc19wb3dlcl9vbihjbGtwKSkN
Cj4gPiArICAgICAgICAgICAgIHJldHVybiAwOw0KPiA+ICsNCj4gPiArICAgICByZXQgPSByZWdt
YXBfbXVsdGlfcmVnX3dyaXRlKGNsa3AtPmNsa3IucmVnbWFwLA0KPiBjbGtwLT5zZXFfcG93ZXJf
b24sDQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjbGtwLT5udW1fc2Vx
X3Bvd2VyX29uKTsNCj4gDQo+IE9uIGEgbGF0ZXIgcGF0Y2gsIEkgbWVudGlvbiB0aGUgMjAwIHVz
ZWMgc2xlZXAgd2hpbGUgaG9sZGluZyBhIHNwaW5sb2NrLg0KPiBZb3Ugc2hvdWxkIGJlIGFibGUg
dG8gbW92ZSB0aGF0IGhlcmUgb3V0c2lkZSB0aGUgcmVnbWFwLg0KDQpBY2suDQoNCj4gDQo+ID4g
KyAgICAgaWYgKHJldCkNCj4gPiArICAgICAgICAgICAgIHJldHVybiByZXQ7DQo+ID4gKw0KPiA+
ICsgICAgIHJldHVybiB3YWl0X2ZyZXFfcmVhZHkoY2xrcCk7DQo+IA0KPiBJZiB0aGlzIHRpbWVz
IG91dCwgdGhlbiB0aGUgUExMIHN0YXlzIHBvd2VyZWQgb24uIFNob3VsZCB0aGUgb2ZmIHBvd2Vy
IHNlcXVlbmNlDQo+IGJlIHJhbj8NCj4gDQoNCkFjay4NCg0KQmVzdCBSZWdhcmRzLA0KWXUtQ2h1
bg0K

