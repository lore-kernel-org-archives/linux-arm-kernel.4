Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7ABE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LaJSLFsD;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GDaJbEh/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Message-ID:Date:Content-Transfer-Encoding:Content-Type:Mime-Version:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0pjsfBj7PEqvrIL5Ce+zJjXI18+M7YUqVClm9z/2EpY=; b=LaJSLFsD1NXRfG
	0ZVYd1qiiRpXUmlQBtfiKu+g0Lgmqtp8tr3Nn5vKLOFPa2hyLaOqpIpAhdALsRCk1PG6NN7hXn5ux
	N853gkodR+77i2wIGJtsR1dgju8b6errqrkARzAh8VmmB0gxguqmZQ7SyrK+rC45c/lp38fyhddkX
	XXRFIdaE53/ZdqyOERGK66UPb9h246pBePhOT4PILrSYnQt9PXLikvcKEFW5wLg6bv03E9Hpa2eNT
	0BSU0Mt5IP9lizGRBOztDkjeslQjn6FSxPaimSs1WXu4kxvrhQf+1aR1R0X8Rkpb8mYoSdWd+XESm
	s/tOc510n34jm1CUVPYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSCr-00000001Rjm-2M3n;
	Fri, 18 Dec 2026 07:16:45 +0000
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSCH-00000001RgH-4BIO;
	Fri, 18 Dec 2026 07:16:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797578163; bh=0pjsfBj7PEqvrIL5Ce+zJjXI18+M7YUqVClm9z/2EpY=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=GDaJbEh/J2yV3xsgLSj/xc71syUCDKUZ9D8huyRazNUOQXqFp+gTTZFSuF1t7eyNI
	 9nKJj1OezkRg98ARRjbzAbXso+nhLqVd+q0rxZqEhP8Y/U8oEOC5wHqK/uzwJNlw83
	 fvvZ+TI+7ju+qJ9kZHxIqD+5eAadpOn5aj3RmhbM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-XMAILINFO: N8i9SvusUD3baNTIQBk1K4dZ3j+wH8SOSMNhH0GTtqCvrry3T5gOm6KAq6FPBF
	 tsYsGqz1HDGD2T9af3CAeVrAruASdNYMsxf8+7kgYLAFqfCvQyTeU7/BzToZ0Ojq56MFmIzuSWgVj
	 AmfqRbq3Bpg5VZyf+JhJJXTvqsOb+Cen5ahUY2ja1B0A8nsZu2/JJyNAnUbv7aF6rUpwBzXjLRAEl
	 KXBZ6J/Sefp6IUQcmK3TK/nWDyP70jk3rbQ6zmSXBcEOWuXN8triMH7e9IY5bi7KQtIjbiDVXw/v8
	 OzM1rZwdboAjfjr8doklq38bzJp6NoGNE1RB0HNY4w99E3UzJeU02o0inlW6B2KK2IsDlpkpJc+l5
	 rhlQ1CjHVKuN0Z9TByiBeUe76TrLKKVyBu6IYYqhzVniklcKBqx/Wn1mFlP5IrhTDZN0EXsA0TEw+
	 m6GFeJY1I6nkoWJpGHVPkj4C2Km7xEVn682lyHdXN134YJNuTw8MD1BHEC3e1X5PXo9j4InTCtNrL
	 shzeDronYRaEDwr9eQzAsgKEPZmEWRJlMyJ0MyFDvawRGG/shJNgRbScmvhJVbpGivnClc/5zRk11
	 nGDQm7ILiWGVS1DImmKWdc60+y1F2HFpZznvurQTKkvaIxS9xcnds8/CCAPO3qSw6yoIeWr6i7wiJ
	 PP1SB+XGTp5nCAWchvea5HWMU67KAnrOgi/0gPAmhwljo4ITWJTjwS+gOdpMPdTVnED+HkvDgW8EA
	 5D2B1th8iMNi+L3NblSe6JH6uKK3LjcpcyjcRIppK/3VoRtaM6CTsT3cPT3esM5gayzR6KxjngC//
	 uNwqzPLO86v44DNL4PvP9zZZLxlwLZ1pnyC4YCwaot4x1fmvi9VBafW8atab+3Cd0WbmsQgFWdNE7
	 pB0PJoHy/jJFE5XtIvW9aybPVdzTxOpXdAjtqCFnK37cFOJPklhezeWHF6fseE4It8Y1auWvutitK
	 5Ku8+UglamvgMlE+aV6eHryFik3aryfHwRAnsnYZCXlKZkirRIRwHAiw5wPZRjrdlfGS5RM7fWk/+
	 fpiKLTDDDxxBGaqPudigE+5BWirvZszwaG229M9NZhA/kWnY=
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize timecounter timestamp conversion
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Fri, 18 Dec 2026 15:16:01 +0800
X-Priority: 3
Message-ID: <tencent_CF51DCAFAB698EE65F662E4164842C801505@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
	<179753141375.3144.9802801215053634027@kernel.org>
In-Reply-To: <179753141375.3144.9802801215053634027@kernel.org>
X-QQ-mid: xmsezb41-0t1797578161tu722z9m6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_231613_184220_61A6E17F 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IERvZXMgdGFraW5nIHByaXYtPnRpbWVzdGFt
cF9sb2NrIGhlcmUgYWRkIGF2b2lkYWJsZSBwZXItZnJhbWUgb3ZlcmhlYWQKPiBvbiB0aGUg
aGFyZGlycSBob3QgcGF0aD8KClRoZSBzcGlubG9jayBhZGRzIHNvbWUgb3ZlcmhlYWQgcGVy
IGZyYW1lLiBJdCBmaXhlcyB0aGUgcmFjZSBieQpwcm90ZWN0aW5nIHRpbWVjb3VudGVyX2N5
YzJ0aW1lKCkgd2l0aCB0aGUgc2FtZSBsb2NrIHRoYXQgMDkvMTAKdXNlcyBmb3IgdGltZWNv
dW50ZXJfcmVhZCgpIGFuZCB0aW1lY291bnRlcl9pbml0KCkuIEkgc2VlIGEgc2VxbG9jawph
cyBhIHBvc3NpYmxlIG9wdGltaXphdGlvbi4KCj4gQ29udmVydGluZyB0aW1lc3RhbXBfbG9j
ayB0byBhIHNlcWxvY2tfdCB3aXRoIGEgbG9ja2xlc3MKPiByZWFkX3NlcWJlZ2luKCkvcmVh
ZF9zZXFyZXRyeSgpIGxvb3AgaW4gcmtjYW5mZF9za2Jfc2V0X3RpbWVzdGFtcCgpCj4gd291
bGQgcHJvdmlkZSB0aGUgc2FtZSB0ZWFyLWZyZWUgc25hcHNob3Qgd2l0aG91dCBwZXItZnJh
bWUgYXRvbWljCj4gd3JpdGVzLCBjYWNoZWxpbmUgYm91bmNpbmcsIG9yIHR4X2xvY2sgbmVz
dGluZy4KCkkgdGVzdGVkIGJvdGggaW1wbGVtZW50YXRpb25zIG9uIGFuIFJLMzU4OCBydW5u
aW5nIGEgbm9uLVJUIGtlcm5lbCwKd2l0aCB0d28gQ0FOIGNvbnRyb2xsZXJzIGV4Y2hhbmdp
bmcgQ2xhc3NpY2FsIENBTiBmcmFtZXMgYXQgMSBNYml0L3MKYW5kIGFib3V0IDkwJSBidXMg
bG9hZC4gQSBzZXFsb2NrIHJlZHVjZWQgdGhlIG1lZGlhbiB0aW1lc3RhbXAKY29udmVyc2lv
biB0aW1lIGZyb20gNDguNiBucyB0byA0Mi43IG5zIGZvciBib3RoIFJYIGFuZCBUWC4gQWNy
b3NzCnNpeCBwYWlyZWQgcnVucywgSSBzYXcgbm8gY29uc2lzdGVudCBpbXByb3ZlbWVudCBp
biBJUlEgaGFuZGxpbmcKdGltZSwgVFggbG9jayBob2xkIHRpbWUgb3IgdXNlci12aXNpYmxl
IFRYIGxhdGVuY3kuCgpTd2l0Y2hpbmcgdG8gYSBzZXFsb2NrIHdvdWxkIGFsc28gcmVxdWly
ZSBjaGFuZ2VzIHRvIGJvdGggd3JpdGVycy4KR2l2ZW4gdGhlIHNtYWxsIGdhaW4gYW5kIHRo
ZSB3aWRlciBzY29wZSBvZiB0aGUgY2hhbmdlLCBJIGRvbid0CnBsYW4gdG8gc3dpdGNoIHRv
IGEgc2VxbG9jayBpbiB0aGlzIHNlcmllcy4KCkJlc3QgcmVnYXJkcywKQ3VuaGFvIEx1Cg==


