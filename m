Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E49A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0ww8TWR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SDRhK0MA;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=f32AxORi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GPLwnGJTp/4umGXsSKIectAzSho/wJvYs4fuZR+lRmQ=; b=U0ww8TWRi5XqeaijXGhLdpM6/A
	Zsz5RPV0B1bhK/mve4VjcndLKTMI36Q/5XSmNDWWSeOYGhLpGLcTIONGmK7PLhtVc0gstnFh99urD
	XEMevo/VjQH2cnuvfxojksZ8IBavKQugDjfOQTv/9e98ytAXlt0MeVNdAoLrJWgJXcoRpkBtvAAmD
	av1/nekgFpDCFxUsJwYI7NbWBLt0iB3eFKGJJDz+MtkcK2P93JeBY8yg4lVnQrrJBZ990pDiJocjS
	IlfD2RDodgJ6a3f5TQwteNAsJeaAWE2StssYn1oD6EOJXzOd4tmfZozapXnUSLlgxVrtUBaEyFyjo
	31PXH1wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBm4-0000000B1pD-06Ph;
	Wed, 09 Dec 2026 07:07:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBm1-0000000B1oZ-3e0v;
	Wed, 09 Dec 2026 07:07:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=GPLwnGJTp/4umGXsSKIectAzSho/wJvYs4fuZR+lRmQ=; b=SDRhK0MAUzN4hrZa971/3mgTob
	pkzRSMOqeftWdcncptvs65T99jivgHLFYFpUc5G8+TYRsoFqVrzJv/5TME7vi0ahNz6lovlh/HVpg
	0AgFn2NSBeXnbxmxYJqnFFLLo8qzgnpgl+Hl7CzdzTU5Zs3eZzPxsxn5T33NF90tXMhECnRo1rO2d
	8NM69sy2bwq4wym9gSqEXYqpXeMeVrGLGBPA0eWmUH//BuHuzDjwE7PfY4nKWGxBmd58NRoxJbwo7
	JJItqOrDaKi6xRBxu3hObO/acVwvi8aHB6QpaZ3+ZT/hkVin+cWk6xc+uWsTNnCtHCiA0hgnsOivJ
	vwsP/NRg==;
Received: from rtits2.realtek.com ([211.75.126.72] helo=rtits2.realtek.com.tw)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBlw-00000000SID-1E2K;
	Wed, 09 Dec 2026 07:07:30 +0000
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B9774v242550748, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796800024; bh=GPLwnGJTp/4umGXsSKIectAzSho/wJvYs4fuZR+lRmQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=f32AxORibCOC9BUKT/H/fBjuLPJXriKrVV8bOF8Cjo7AGWCrr3ogPwvkKoDDhCkUB
	 H/y855AWGCIuos0lQOci3QZD3YuAVAj+dR41cph9+Ng9rN6s7WLVxdSoEGdlEkuRiV
	 TL/w9t1x/HphJssldqCc92cOB1FV0oj6E3CEQTXObGAYe/xrM1wXNw/Zf+2KhfgRhE
	 yrThzwcYgKd7EuB+02S41jNbTUnlE+5Rnn9ypiF8L/+9zWnw7xJrM18m5OgHONteyC
	 bYpSITfSdrOGwuiegMy07sk0X3IdX/Kmad0VDgYMlq3M3E3VnL4gJnMW0MNTbO6NF/
	 sy5wQ5eVTTKaA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B9774v242550748
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:07:04 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:07:05 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 15:07:05 +0800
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
Subject: RE: [PATCH v17 7/9] clk: realtek: Add RTD1625-CRT clock controller
 driver
Thread-Topic: [PATCH v17 7/9] clk: realtek: Add RTD1625-CRT clock controller
 driver
Thread-Index: AQHde7yKupWGu0NH50uOB6gXInDF2rdR/jkAgAJiD8A=
Date: Wed, 9 Dec 2026 07:07:04 +0000
Message-ID: <ddd3f9a93dd24a6ca9b18e8dc58117f7@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-8-eleanor.lin@realtek.com>
 <179669780803.76296.4972159560624106692.b4-review@b4>
In-Reply-To: <179669780803.76296.4972159560624106692.b4-review@b4>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070728_973415_73FC886B 
X-CRM114-Status: GOOD (  15.66  )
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

SGkgQnJpYW4sDQoNCj4gPiArc3RhdGljIGNvbnN0IHN0cnVjdCByZWdfc2VxdWVuY2UgcGxsX2Fj
cHVfc2VxX3Bvd2VyX29uW10gPSB7DQo+ID4gKyAgICAge1JURDE2MjVfUkVHX1BMTF9BQ1BVMiwg
ICAgICAgICAweDV9LA0KPiA+ICsgICAgIHtSVEQxNjI1X1JFR19QTExfQUNQVTIsICAgICAgICAg
MHg3fSwNCj4gPiArICAgICB7UlREMTYyNV9SRUdfUExMX0FDUFUxLCAgICAgICAgIDB4NTQwMDB9
LA0KPiA+ICsgICAgIHtSVEQxNjI1X1JFR19QTExfU1NDX0RJR19BQ1BVMiwgMHgxZTFmOGV9LA0K
PiA+ICsgICAgIHtSVEQxNjI1X1JFR19QTExfU1NDX0RJR19BQ1BVMCwgMHg0fSwNCj4gPiArICAg
ICB7UlREMTYyNV9SRUdfUExMX1NTQ19ESUdfQUNQVTAsIDB4NSwgMjAwfSwNCj4gDQo+IFNpbmNl
IHlvdSBoYXZlIGEgMjAwIHVzIGRlbGF5IGhlcmUsIGFuZCB0aGlzIGlzIGEgTU1JTy1iYWNrZWQg
cmVnbWFwLCBhbmQNCj4gaXQncyBnb2luZyB0byBzbGVlcCB3aGlsZSBob2xkaW5nIGEgc3Bpbmxv
Y2ssIGFuZCBjYW5fc2xlZXAgaXMgbm90IHNldC4NCj4gDQo+IEkgc2VlIGEgMjAwIHVzIGRlbGF5
IGF0IHZhcmlvdXMgc2VxdWVuY2VzLiBJbnN0ZWFkIG9mIGNhbl9zbGVlcCwgaXQgd291bGQgYmUN
Cj4gYmV0dGVyIHRvIHNwbGl0IHRoZSBzZXF1ZW5jZXMgYXQgdGhlIDIwMCB1cyBzbGVlcCwgYW5k
IGp1c3Qgc2xlZXAgaW5zaWRlIHRoZQ0KPiBwcmVwYXJlIGZ1bmN0aW9uLiBUaGF0IHdheSB0aGUg
TU1JTyBvcGVyYXRpb24gY2FuIGtlZXAgdGhlIGZhc3QgcGF0aCB3aXRoDQo+IHRoZSBzcGlubG9j
ay4NCj4gDQoNCkFncmVlZCwgd2lsbCBjaGFuZ2UuDQoNCj4gPiArICAgICB7UlREMTYyNV9SRUdf
UExMX0FDUFUyLCAgICAgICAgIDB4M30sDQo+ID4gK307DQo+ID4gKw0KPiA+ICtzdGF0aWMgY29u
c3Qgc3RydWN0IHJlZ19zZXF1ZW5jZSBwbGxfYWNwdV9zZXFfcG93ZXJfb2ZmW10gPSB7DQo+ID4g
KyAgICAge1JURDE2MjVfUkVHX1BMTF9BQ1BVMiwgICAgICAgICAweDR9LA0KPiA+ICt9Ow0KPiA+
ICsNCj4gPiArc3RhdGljIGNvbnN0IHN0cnVjdCByZWdfc2VxdWVuY2UgcGxsX2FjcHVfc2VxX3By
ZV9zZXRfZnJlcVtdID0gew0KPiA+ICsgICAgIHtSVEQxNjI1X1JFR19QTExfU1NDX0RJR19BQ1BV
MCwgMHg0fSwgfTsNCj4gPiArDQo+ID4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgcmVnX3NlcXVlbmNl
IHBsbF9hY3B1X3NlcV9wb3N0X3NldF9mcmVxW10gPSB7DQo+ID4gKyAgICAge1JURDE2MjVfUkVH
X1BMTF9TU0NfRElHX0FDUFUwLCAweDV9LCB9Ow0KPiA+ICsNCj4gPiArc3RhdGljIHN0cnVjdCBy
dGtfY2xrX3JlZ21hcF9wbGwgcGxsX2FjcHUgPSB7DQo+ID4gKyAgICAgLmNsa3IuaHcuaW5pdCAg
ICAgICAgICA9IENMS19IV19JTklUX0ZXX05BTUUoInBsbF9hY3B1IiwNCj4gIm9zYzI3bSIsICZy
dGtfY2xrX3BsbF9vcHMsDQo+ID4gKw0KPiA+ICtDTEtfR0VUX1JBVEVfTk9DQUNIRSksDQo+IA0K
PiBBZGQgYSBjb21tZW50IHRvIGRvY3VtZW50IHdoeSBDTEtfR0VUX1JBVEVfTk9DQUNIRSBpcyB1
c2VkIGhlcmUsIGFuZA0KPiB0aGUgb3RoZXIgcGxhY2VzLg0KPiANCg0KSSBjYXJyaWVkIG92ZXIg
Q0xLX0dFVF9SQVRFX05PQ0FDSEUgZnJvbSBvdXIgZXhpc3RpbmcgZHJpdmVycyBvdXQgb2YgaGFi
aXQuDQpXaWxsIHJlbW92ZSBpdC4NCg0KWy4uLl0NCg0KPiA+ICtzdGF0aWMgUlRLX0NMS19SRUdN
QVBfR0FURV9IVyhjbGtfZW5fbWlzYywgJmNsa19zeXMuaHcsIENMS19JU19DUklUSUNBTCwNCj4g
PiArMHg1MCwgMCwgMSk7DQo+IA0KPiBBZGQgYSBjb21tZW50IGFib3V0IHdoeSBDTEtfSVNfQ1JJ
VElDQUwgaXMgaGVyZSwgYWxvbmcgd2l0aCBhbnl3aGVyZSBlbHNlLg0KPiANCg0KQWNrLiBXZSB1
c2UgQ0xLX0lTX0NSSVRJQ0FMIGhlcmUgYmVjYXVzZSB0aGVzZSBnYXRlcyBhcmUgZW5hYmxlZCBi
eSB0aGUgYm9vdA0KY29kZSBhbmQgaGF2ZSBubyBjb25zdW1lciBpbiBMaW51eC4NCg0KQmVzdCBS
ZWdhcmRzLA0KWXUtQ2h1bg0K

