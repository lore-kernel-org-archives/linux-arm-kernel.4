Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19446606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gf3nuOrh;
	dkim=pass (2048-bit key, unprotected) header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=UXdKROVP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=; b=gf3nuOrhA2enAU/9CzXh7QIU0k
	QU3r7QbTNgiBYMl0tg3fVUMbXQaLYScWQowXt1VWHwZ6/wT13aWT/KWuyaZRqy1FYt6c0+OxQtPyR
	ChjqTi4DX4xjKTbuFeOFXXkGwa/rZ9vsdeJ44P6yQaBeujRzj/ISeY+2r+hArjw71eZ8oFe/tz5BM
	5m70ecKRGmccjjjdE9PA2X6fy1XFCU/RpMbz3jxcAWq/xeyaba3sIl3PBgISFlmB9Moe+OjmbyV0q
	CErgci0YmVJZqACvf9DxnEMcitNFpc5xLS5EcP6LLH8CkqFht+IE/sYFMKHSbgA4Qqa6abmSPJm37
	g0niEEig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacjq-00000006joL-2zv2;
	Mon, 07 Dec 2026 17:42:59 +0000
Received: from mx3.securetransport.de ([116.203.31.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacjn-00000006jlo-2x1s
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:42:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dh-electronics.com;
	s=dhelectronicscom; t=1796665356;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=UXdKROVPEGTLUy2tw0lGKb8OBSHfWo/Zvk/KYnuyEtCvuf/tnpxAsc5ARGJD/yx6R
	 03sOZcbfJKFk/NtirH04IN2hl40G3ZPwciST4CcleLzmUYrcTTkVqVFszQJ18nhYQ4
	 1Ji9T6si6VepJgFNqxNiyfQSzOWgRDY+U/OH2UeHEvxNvm05Q8SOqlSqCX5ag16qg7
	 QNprCNI4mlsfPycunM54nplEKJ2stj9mxL2UYHT0JDmUVSkLwgOQFptqS9HKoX//3k
	 6fA7mbfFrBJ7QMRkdm+/HyARVpi17pgTjfncmURtGtauiSaK6IPWzf4ggG0yuzrAmw
	 tVwJIJgWKN2Iw==
X-secureTransport-forwarded: yes
From: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Complaints-To: abuse@cubewerk.de
To: Marek Vasut <marex@nabladev.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
CC: Pascal Zimmermann <pzimmermann@dh-electronics.com>, Conor Dooley
	<conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>, Frank Li
	<Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring
	<robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, kernel
	<kernel@dh-electronics.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>
Subject: RE: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
Thread-Topic: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin
 configuration
Thread-Index: AQHdfNxvka56chsGIUmKS9A5oSlWCbc+vxUAgAFGNICAAAaZYP//+gAAgBHkgnA=
Date: Mon, 7 Dec 2026 17:42:34 +0000
Message-ID: <81a68047accd4ef58e0912922551befc@dh-electronics.com>
References: <20261125125621.6734-1-cniedermaier@dh-electronics.com>
 <a57373f2-dfb2-4344-8e2c-6621a623d170@nabladev.com>
 <4ef4ff8128b049d59a0ab23bea906468@dh-electronics.com>
 <5e607c068ea54d5a859e1de82c1574b7@dh-electronics.com>
 <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
In-Reply-To: <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094256_110592_F062AC65 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -2.1 (--)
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

RnJvbTogTWFyZWsgVmFzdXQgPG1hcmV4QG5hYmxhZGV2LmNvbT4NClNlbnQ6IFRodXJzZGF5LCBO
b3ZlbWJlciAyNiwgMjAyNiAxMDoyNiBBTQ0KPiBPbiAxMS8yNi8yNiA5OjUxIEFNLCBDaHJpc3Rv
cGggTmllZGVybWFpZXIgd3JvdGU6DQo+PiBGcm9tOiBDaHJpc3RvcGggTmllZGVybWFpZXIgPGNu
aWVkZXJtYWllckBkaC1lbGVjdHJvbmljcy5jb20+DQo+PiBTZW50OiBUaHVyc2RheSwgTm92ZW1i
ZXIgMjYsIDIwMjYgOToyNSBBTQ0KPj4+PiBPbiAxMS8yNS8yNiAxOjU2IFBNLCBDaHJpc3RvcGgg
TmllZGVybWFpZXIgd3JvdGU6DQo+Pj4+PiBGcm9tOiBQYXNjYWwgWmltbWVybWFubiA8cHppbW1l
cm1hbm5AZGgtZWxlY3Ryb25pY3MuY29tPg0KPj4+Pj4NCj4+Pj4+IFRlc3RzIGhhdmUgc2hvd24g
dGhhdCwgd2l0aCB0aGUgY3VycmVudCBwaW4gY29uZmlndXJhdGlvbiBvZiB0aGUNCj4+Pj4+IGVN
TUMgKHVzZGhjMiBpbnRlcmZhY2UpIHJlYWQgZXJyb3JzIGNhbiBvY2N1ciB3aXRoIGEgY2VydGFp
bg0KPj4+Pj4gdHlwZSBvZiBlTU1DIGNoaXBzLg0KPj4+Pg0KPj4+PiBXaGljaCBjaGlwcyBhcmUg
dGhvc2UgPw0KPj4+DQo+Pj4gVGhlIHByb2JsZW1zIG9jY3VycmVkIHdpdGggY2hpcHMgZnJvbSBN
YWNyb25peC4NCj4+DQo+PiBUbyBiZSBtb3JlIHNwZWNpZmljLCB0aGUgbW9kZWwgdGhhdCdzIGNh
dXNpbmcgcHJvYmxlbXMgaXMgY2FsbGVkDQo+PiB0aGUgTWFjcm9uaXggTVg1MkxNMDRBMTFYVlcu
DQo+IFRoaXMgd291bGQgYmUgZ29vZCB0byBoYXZlIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0K
V2lsbCBhZGQgdGhlIHR5cGUgaW4gdmVyc2lvbiAzLg0KDQpSZWdhcmRzDQpDaHJpc3RvcGgNCg==

