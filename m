Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE660606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 05:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JkQNd5ld;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Kd/D2Gzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Message-ID:Date:Content-Transfer-Encoding:Content-Type:Mime-Version:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9cxGlgkU/KIFKiRsF4No5f43bUHoN1VqCAvSe7R64R4=; b=JkQNd5ldQqafNI
	qbOFxKT9GjZhnBxx78O0wuzNyG5mmoxoJMcU75S8HqFQaXDOw9vydgSJe5UQhTS85/4zZqvjKzs2T
	fQrIF9O2GyIjzDkZRsbhVDLeOAytCrqc8PvlM3aAZ//1hBpwENNBl42u4MuG9i6GWTUxtsqp+V8El
	Qo2gOrOo8f0uXSSPLzQO0umfPBc9AnZJpCwTbT7UufnfVZYLDt36+f06VSzR7brfziSPikClVzDAv
	eb3KHn8fsmXa8WLqAfb+367dDni5iNpE9DfMeHJpzzulWfsie5ODkRWZ9DbqNKKw/qUE5qsa1CdNA
	+ii7RbiPbwHg8M8/aOCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQxG-00000001GYd-42Uf;
	Fri, 18 Dec 2026 05:56:34 +0000
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQxD-00000001GXr-2pGi;
	Fri, 18 Dec 2026 05:56:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797573385; bh=9cxGlgkU/KIFKiRsF4No5f43bUHoN1VqCAvSe7R64R4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Kd/D2GzxrFQEt1on54tx9ki9aG/F3iOJ5FeSvx6SvG/nrfZq2/L6HT6RVl28iydnr
	 3K2Prad7IiJDPhAUqUhG84hVaeeudKVQWZMskQL2SQ/Cc43rEskN45JVYbaxsSQ8bn
	 cIJBYw7IIQZT2uA7b3G6rKN8w02SObP1Ym0ZjX5g=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-XMAILINFO: N8i9SvusUD3bORQ/9LYpqLT9pTfJQOLZ6m62CIOXvI3G+Pj+Qch1jNulEglnW7
	 6uaSbhoDW1KbknJR42lZFGaW0y/XdCdx5u3B0J/72GqBlZ+uX5iCfr3b9//FTbvBkmSvNpnEaHAJz
	 ThIWU9fNKYGsjq8iZTTtu5VgmfJIVJkiZh3JjjHIBCsHV+oH6jBYFsLmY4HfRro9qSdc1yGpFYcIP
	 AYyIEmhpSDfktsPoTB61S20cGp9gX8UKThOmJ4ZHATU+Dr0lJN3gXEDEYwO2w+GWeG389nAq2YdU+
	 0y9jbkoWIBsfr4BMcvaKhLTRM9heTdp04sKX+PawV5b4K7Q1uB7bSCpa1VW8Xsc8gJBNXej9ERaUV
	 mRwXJm8Guv2bLJ8PmMqDjCZg/TJKKplU07Mx4qmEloF3y+Ckas71PH/JKbsl6lpNZzGby1ZPbAx5U
	 mytbPXp8EqQGkjsf+FeG2fNuJsHmoiJM+bs9FtOqNnRMdXb8Bro+Zxf3OR1/fpXVC8/mQW3OUi2V0
	 oaMavPIS5lhQBPD87I3UROP55QU8afvm2YMKtvwb4rm84r4at8u4XuIbHtc0gLuingZy1hjIVZQzh
	 XSpJHV8X46DhyID0ptwBYwVOlSFni0GS3oi+evQ03boL6pvNvl27GHepMhKFNO7Pyysx4Dq8DX6yS
	 87/tUBVOnM5Z+YacZLGbzX96Y87LHeKMxH/TBE4nOlFF/8xOdoz0GrrfR1pD7aWruXfU/ezubIArn
	 a1xauUZ3dquomjKzciQvuz9yMKbNkhr+0PaKbw4g6mIE7MeF30Fct4bZmKhNkAjnpRDqU7w2/jUYi
	 oajsBFzRG8aEzQVSeGT0H4vtu4oHC/ajsy6fYz+iJXR39fIQlWtVpE3CFC7Q9zySwapz0jdpUy3Nk
	 qfhM/bMtaD3kHW99r5TuLg7O98w0/+YrmtnFfG5yp/W0dFTPJnxKMAIoHnr2z7l3vrLlNwF7gl4ta
	 8HtyDRcoe86g6vOJxkukziUevJ34mcJFphsB5Wuy/v6oghiqKS/yyiQEVEvGlX3jlL+iZqEb9RHvP
	 jnzLqErcRbQMYWe7QysTJ/YSteFUO2P8aJJD13dmmPmeEWhhKRBdxXgBTQ9jiPwONntzzHGMX3v/J
	 RR1H6oKw9Ls0bw==
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzYXNoaWtv?=" <netdev-bot+sashiko@kernel.org>
Cc: "=?utf-8?B?bWts?=" <mkl@pengutronix.de>, "=?utf-8?B?a2VybmVs?=" <kernel@pengutronix.de>, "=?utf-8?B?bWFpbGhvbA==?=" <mailhol@kernel.org>, "=?utf-8?B?aGVpa28=?=" <heiko@sntech.de>, "=?utf-8?B?c29ja2V0Y2Fu?=" <socketcan@hartkopp.net>, "=?utf-8?B?ZGF2ZW0=?=" <davem@davemloft.net>, "=?utf-8?B?ZWR1bWF6ZXQ=?=" <edumazet@kernel.org>, "=?utf-8?B?a3ViYQ==?=" <kuba@kernel.org>, "=?utf-8?B?cGFiZW5p?=" <pabeni@redhat.com>, "=?utf-8?B?aG9ybXM=?=" <horms@kernel.org>, "=?utf-8?B?Y29yYmV0?=" <corbet@lwn.net>, "=?utf-8?B?c2toYW4=?=" <skhan@linuxfoundation.org>, "=?utf-8?B?cmR1bmxhcA==?=" <rdunlap@infradead.org>, "=?utf-8?B?d2c=?=" <wg@grandegger.com>, "=?utf-8?B?bGludXgtY2Fu?=" <linux-can@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bGludXgtZG9j?=" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH RESEND net v10 08/10] can: rockchip_canfd: retry the outstanding TX buffer
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Fri, 18 Dec 2026 13:56:23 +0800
X-Priority: 3
Message-ID: <tencent_042D3423327C098423DC014E881B7E004D08@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
	<179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <179753141219.3144.5327008314506793874@kernel.org>
X-QQ-mid: xmsezb41-0t1797573383tneig37e1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215632_246100_2323BBA2 
X-CRM114-Status: GOOD (  13.75  )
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

SGksCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiBhIG1hbnVhbCByZXN0YXJ0IHJhY2Ug
d2l0aCBya2NhbmZkX2NoaXBfc3RvcCgpIGFuZCBjYW5fYnVzX29mZigpIGhlcmU/CgpZZXMu
IFRoZSBvcmlnaW5hbCBkcml2ZXIgYWxzbyBwdWJsaXNoZWQgQ0FOX1NUQVRFX0JVU19PRkYg
YmVmb3JlCnJlc2V0dGluZyB0aGUgY29udHJvbGxlciBhbmQgZHJvcHBpbmcgY2Fycmllci4g
QSBjb25jdXJyZW50IG1hbnVhbApyZXN0YXJ0IGNvdWxkIGlzc3VlIGEgc2Vjb25kIHJlc2V0
IHdoaWxlIHRoZSBmaXJzdCB3YXMgaW4gcHJvZ3Jlc3MuCgo+IE9uIHJrMzU2OCBhbmQgcmsz
NTg4LCBwcml2LT5yZXNldCBhc3NlcnRzIGJvdGggdGhlIGNvcmUgYW5kIEFQQiByZXNldHMK
PiAoU1JTVF9DQU54IGFuZCBTUlNUX1BfQ0FOeCkgZm9yIDIgbWljcm9zZWNvbmRzLiBCZWNh
dXNlIHJrY2FuZmRfc2V0X21vZGUoKQo+IGFjY2Vzc2VzIFJLQ0FORkRfUkVHX0lOVF9NQVNL
IGJlZm9yZSBzeW5jaHJvbml6ZV9pcnEoKSwgTU1JTyBjYW4gaGl0IHRoZQo+IGNvbnRyb2xs
ZXIgaW4gQVBCIHJlc2V0LCByaXNraW5nIGJ1cyBzdGFsbHMgb3IgU0Vycm9yL1NMVkVSUiBh
Ym9ydHMuCgpUaGUgbmV3IElOVF9NQVNLIHdyaXRlIGFuZCByZWFkYmFjayBjYW4gb3Zlcmxh
cCBBUEIgcmVzZXQuIEZvcgphbiBpZGVhIG9mIHRoZSB0aW1pbmcsIHRoZSBSSzM1ODggdHJh
Y2VzIGZyb20gdjkgc2hvdyAxNC0xNiB1cwpvbiBub24tUlQgYW5kIDIxLTI0IHVzIG9uIFBS
RUVNUFRfUlQgb3ZlciB0ZW4gbWFudWFsIHJlY292ZXJ5CnJ1bnMgZWFjaC4gSSBtZWFzdXJl
ZCBmcm9tIGVudHJ5IHRvIHJrY2FuZmRfdGltZXN0YW1wX3N0b3AoKSwKanVzdCBhZnRlciBC
VVNfT0ZGIHdhcyBwdWJsaXNoZWQsIHRvIHRoZSB0cmFjZXBvaW50IGFmdGVyIHRoZQptYXNr
IHJlYWRiYWNrLiBUaGlzIGluY2x1ZGVzIHRyYWNpbmcgb3ZlcmhlYWQuIFRoZSB3aW5kb3cg
Zm9yCk1NSU8gZHVyaW5nIEFQQiByZXNldCBpcyBzaG9ydGVyLgoKVGhlIGRyaXZlciBxdWV1
ZXMgQ0FOX0VSUl9CVVNPRkYgYWZ0ZXIgcmVzZXQsIHNvIGEgbWFudWFsIHJlc3RhcnQKaW4g
cmVzcG9uc2UgdG8gdGhhdCBmcmFtZSBjYW5ub3QgaGl0IHRoaXMgd2luZG93LiBBdXRvbWF0
aWMgcmVzdGFydAppcyBhbHNvIHNjaGVkdWxlZCBhZnRlciByZXNldC4gSXQgd291bGQgdGFr
ZSBhbiBpbmRlcGVuZGVudCBtYW51YWwKcmVxdWVzdCB3aXRoIHJlc3RhcnRfbXMgc2V0IHRv
IHplcm8gdG8gcmFjZSB0aGUgaGFuZGxlci4gSSBleHBlY3QKdGhhdCB0byBiZSB2ZXJ5IHVu
bGlrZWx5IGluIG5vcm1hbCB1c2UuCgo+IENhbGxpbmcgcmtjYW5mZF9jaGlwX3N0b3AoKSBh
bmQgY2FuX2J1c19vZmYoKSBiZWZvcmUgcHVibGlzaGluZwo+IENBTl9TVEFURV9CVVNfT0ZG
IHZpYSBjYW5fY2hhbmdlX3N0YXRlKCkgd291bGQgYXZvaWQgYm90aCB0aGUgcmVzZXQgcmFj
ZQo+IGFuZCB0aGUgY2Fycmllci1PSyB3YXJuaW5nLgoKcmtjYW5mZF9jaGlwX3N0b3AoKSBp
dHNlbGYgc2V0cyB0aGUgc3RhdGUgYmVmb3JlIHJlc2V0LiBNb3ZpbmcgaXQKZWFybGllciB3
b3VsZCBzdGlsbCBleHBvc2UgQlVTX09GRiBhbmQgd291bGQgY2F1c2UgY2FuX2NoYW5nZV9z
dGF0ZSgpCnRvIHNraXAgdGhlIHN0YXRpc3RpY3MgdXBkYXRlIGFuZCB0aGUgQ0FOX0VSUl9C
VVNPRkYgZmxhZy4KCkdpdmVuIHRoZSB0aW1pbmcgcmVxdWlyZWQgYW5kIHRoZSBwcmUtZXhp
c3RpbmcgcmFjZSwgSSBkb24ndCBwbGFuCnRvIGNoYW5nZSB0aGUgYnVzLW9mZiBzZXF1ZW5j
ZSBpbiB0aGlzIHNlcmllcy4KCkJlc3QgcmVnYXJkcywKQ3VuaGFvIEx1


