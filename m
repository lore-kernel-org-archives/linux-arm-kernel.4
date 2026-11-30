Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBFC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XlI/TzL0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhdIN4wd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=; b=XlI/TzL03TP7slW975RKE2hFc+
	jESTcXt+/yjaRoSMWNEGQcKyQ18Tvj9dTKeoGC+WkbN7TwV9gwB1X1e+oYVgQO1xuo/rB7UC3EuJe
	wedxr6W+kRzhjDncu6dtTcX3bABUJJkRDJMgxhlMmtuSPfR+3C0/HeZeN9rn/1CRJyGuvbZ14A7K7
	dhhdzdMMraZXgik9muQ7GMlhbEyT1VGQiGBVQlPgyu5D4CFXMRbwp391gSW7dPCpRsC66OPoQPVf8
	JtvoxqasnB7hn4SoWZMh65Aig9812FCME9KyrRy8EEnBJ/eGMQhLhoBYOG1MQTEJlj+aeFo679MOX
	DOHaeTpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2ib-00000004xMu-04kv;
	Mon, 30 Nov 2026 14:51:01 +0000
Received: from mail-qk1-x747.google.com ([2607:f8b0:4864:20::747])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2iE-00000004xDs-1EGU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:50:40 +0000
Received: by mail-qk1-x747.google.com with SMTP id af79cd13be357-93f32050e72so2275856885a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050236; x=1796655036; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=RhdIN4wd1W2x8KyK1duKmsncXWYPSeZVJCtx+3aZdawr5LBIsqVu54J7MdrpbA9Mhy
         jUvMQaTDyTPhR1ePJq6Ng2YQ67CT4lM5xtWp2YRR/lu2h/m9B4WoPKAFKzLKGdumMTES
         Q2LdOrpxcME+s1ecBwvGTKG5QwvUn9YdjAucbs3jUXuPZQxNBmq+r3Yb3Q6psd5Y70HG
         LJaOhfqSycCdWnf0j6cB1fYtEuwHqQDLuZ6egf6qEll67l23KcLw6MXqd/P1ZB8Te1rU
         NKU+Pktpmk1Pu/CHu1HC7j+b1/dBIIWOYRfbZgU4Xpn7cqTYkmXxePqfFpGogFmqPEsJ
         3TFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050236; x=1796655036;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=2PImt5PnDJ5gkAAX6kz7WmFnu1s4CGftLmAuoJvbA/NcJovwuHiUfw57eDiFUIThLb
         8K6qbJIqxD8WO0Jl9IBJGrLJomX4tSsmaifTVKBlmk/bHq0e3sLVHv3uYHp4bWj2aYVt
         wad49igBtrwJ7ZuzbYs1ykYCrhipT8H4GSrUa0yzdmVr8uxWtXyDwJCj3HQu0L9Z3hEj
         FNNHNvrV1GUCIPoGvJWBpTma6E3ki8linzYbkpy0eQDl+vwI4SfrNbLUSGjbKbV/xAPo
         BMXVFi5X5iDqpvGba+OAQKi2nFhkx96c8fNCHKlcc7Yo3IAx9CzeYsHda7kGkT5TqMrI
         sy4A==
X-Forwarded-Encrypted: i=1; AL+hErGgd8cFhbgknO9DSrPEbtBvw55SaaDbcQxrMmKPiDBCvDtSs9Mk6eIlm4ulxqhGM5ClJSWJ1m6PYG+FtJRWANrj@lists.infradead.org
X-Gm-Message-State: APuU4Z9CurAtzKa0OaN0yJmIyzbhYH80n1Ggp1csbJlrivoE8XfS6E7X
	xyKZYuLWjq4aMD8VIUWJ2upZsuKLaJTfjx2cpEa6NfDLSRwd9lIup6vRa/D6wJ8vHh/HPRnDl9f
	GEyGQcntJeA==
X-Received: from qkoe8.prod.google.com ([2002:a05:620a:12a8:b0:946:279:8863])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a094:b0:94a:8bf:19b2
 with SMTP id af79cd13be357-94a08bf1c6dmr2537095885a.31.1796050235649; Mon, 30
 Nov 2026 06:50:35 -0800 (PST)
Date: Mon, 30 Nov 2026 09:50:34 -0500
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com> <179545031306.3135.11482802242328622537@kernel.org>
Message-ID: <willemb.3ade2fe24e53d@google.com>
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, krzysztof.kozlowski@oss.qualcomm.com
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com, 
	UNGLinuxDriver@microchip.com, jensemil.schulzostergaard@microchip.com, 
	ansuelsmth@gmail.com, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	dqfext@gmail.com, sean.wang@mediatek.com, daniel@makrotopia.org, 
	marex@denx.de, john@phrozen.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065038_337530_465A9C98 
X-CRM114-Status: GOOD (  23.40  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDAgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhlIGZpeCBpcyBpbmNvbXBsZXRlIGJlY2F1c2UgaXQgc2tp
cHMgYSBzaWJsaW5nIERTQSBiaW5kaW5nDQo+ICAgIHRoYXQgaGFzIHRoZSBleGFjdCBkZWZlY3Qg
ZGVzY3JpYmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0KPiAtLQ0KDQo+IGR0LWJpbmRpbmdz
OiBuZXQ6IGRzYTogRmxhZyB1bmV4cGVjdGVkIGV0aGVybmV0IHBvcnRzDQoNCj4gU2V2ZXJhbCBE
U0EgYmluZGluZ3MgcmVmZXJlbmNlIGRzYS55YW1sIHBvcnRzLCB1c2UgImFkZGl0aW9uYWxQcm9w
ZXJ0aWVzOg0KPiB0cnVlIiwgYW5kIGxpbWl0IHRoZWlyIHBvcnQgbm9kZSBwYXR0ZXJuIHRvIGEg
c3Vic2V0IG9mIHVuaXQgYWRkcmVzc2VzLg0KPiBCZWNhdXNlIG9mIHRoYXQsIHBvcnQgbm9kZXMg
d2l0aCBhbnkgb3RoZXIgdW5pdCBhZGRyZXNzIHBhc3MgdmFsaWRhdGlvbg0KPiB3aXRob3V0IGEg
d2FybmluZy4gVGhlIHBhdGNoIGRyb3BzIHRoZSB1bml0IGFkZHJlc3MgZnJvbSB0aGUgcGF0dGVy
biBhbmQNCj4gbGltaXRzIHRoZSBwb3J0IHJlZyB2YWx1ZSB3aXRoIGEgbWF4aW11bSBpbnN0ZWFk
Lg0KDQo+IFsgLi4uIF0NCg0KPiA+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sICANCj4gYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gaW5kZXggMTY3Mzk4YWIyNTNh
YS4uMzg0MGIzMzZiZGI5MyAxMDA2NDQNCj4gPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9kc2EvcWNhOGsueWFtbA0KPiA+IEBAIC03NSwxMyArNzUs
MTUgQEAgcGF0dGVyblByb3BlcnRpZXM6DQo+ID4gICAgICB0eXBlOiBvYmplY3QNCj4gPiAgICAg
IGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlDQo+ID4gICAgICBwYXR0ZXJuUHJvcGVydGllczoN
Cj4gPiAtICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFswLTZdJCI6DQo+ID4gKyAgICAgICJeKGV0
aGVybmV0LSk/cG9ydEAiOg0KPiA+ICAgICAgICAgIHR5cGU6IG9iamVjdA0KPiA+ICAgICAgICAg
IGRlc2NyaXB0aW9uOiBFdGhlcm5ldCBzd2l0Y2ggcG9ydHMNCj4gPg0KPiA+ICAgICAgICAgICRy
ZWY6IGRzYS1wb3J0LnlhbWwjDQo+ID4NCj4gPiAgICAgICAgICBwcm9wZXJ0aWVzOg0KPiA+ICsg
ICAgICAgICAgcmVnOg0KPiA+ICsgICAgICAgICAgICBtYXhpbXVtOiA2DQoNCj4gW1NldmVyaXR5
OiBIaWdoXQ0KPiBXYXMgcmVuZXNhcyxyem4xLWE1cHN3LnlhbWwgbGVmdCBvdXQgb2YgdGhpcyBj
b252ZXJzaW9uIG9uIHB1cnBvc2U/IEl0DQo+IGxvb2tzIGxpa2UgaXQgaGFzIHRoZSBzYW1lIHBy
b2JsZW0gdGhlIGNvbW1pdCBtZXNzYWdlIGRlc2NyaWJlcy4gSXQNCj4gcmVmZXJlbmNlcyBkc2Eu
eWFtbCBwb3J0cywgaXRzIGV0aGVybmV0LXBvcnRzIG5vZGUgdXNlcw0KPiBhZGRpdGlvbmFsUHJv
cGVydGllczogdHJ1ZSwgYW5kIGl0cyBwb3J0IHBhdHRlcm4gc3RpbGwgbGltaXRzIHRoZSB1bml0
DQo+IGFkZHJlc3M6DQoNCj4gRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9k
c2EvcmVuZXNhcyxyem4xLWE1cHN3LnlhbWw6DQoNCj4gYWxsT2Y6DQo+ICAgIC0gJHJlZjogZHNh
LnlhbWwjLyRkZWZzL2V0aGVybmV0LXBvcnRzDQo+IC4uLg0KPiAgICBldGhlcm5ldC1wb3J0czoN
Cj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAgICBhZGRpdGlvbmFsUHJvcGVydGllczogdHJ1ZQ0K
PiAgICAgIHBhdHRlcm5Qcm9wZXJ0aWVzOg0KPiAgICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFsw
LTRdJCI6DQoNCj4gVW5kZXIgYSByZW5lc2FzLHJ6bjEtYTVwc3cgc3dpdGNoLCBhIG5vZGUgc3Vj
aCBhcyBwb3J0QDUgb3IgcG9ydEA3IGRvZXMNCj4gbm90IG1hdGNoIHRoaXMgcGF0dGVybi4gSXQg
ZG9lcyBtYXRjaCB0aGUgZ2VuZXJpYw0KPiAiXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCIg
cGF0dGVybiBpbiBkc2EueWFtbCwgc28gb25seSB0aGUgZ2VuZXJpYw0KPiBkc2EtcG9ydC55YW1s
IGNoZWNrcyBhcHBseSBhbmQgaXQgcGFzc2VzIHZhbGlkYXRpb24uIFRoaXMgaGFyZHdhcmUgb25s
eQ0KPiBoYXMgcG9ydHMgMC00ICg0IHBvcnRzIHBsdXMgMSBDUFUgcG9ydCkuDQoNCj4gV291bGQg
dGhlIHNhbWUgY2hhbmdlIHVzZWQgaGVyZSBmb3IgcWNhOGsueWFtbCB3b3JrIGZvciB0aGF0IGZp
bGUgdG9vLA0KPiBpLmUuICJeKGV0aGVybmV0LSk/cG9ydEAiIHBsdXMgcmVnOiBtYXhpbXVtOiA0
Pw0KDQo+IG54cCxuZXRjLXN3aXRjaC55YW1sIGhhcyBhIHdlYWtlciBmb3JtIG9mIHRoZSBzYW1l
IGdhcDoNCg0KPiAgICBldGhlcm5ldC1wb3J0czoNCj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAg
ICBwYXR0ZXJuUHJvcGVydGllczoNCj4gICAgICAgICJeZXRoZXJuZXQtcG9ydEBbMC05YS1mXSQi
Og0KPiAgICAgICAgICB0eXBlOiBvYmplY3QNCj4gICAgICAgICAgJHJlZjogZHNhLXBvcnQueWFt
bCMNCg0KPiBBIG5vZGUgbmFtZWQgcG9ydEAxIChubyBldGhlcm5ldC0gcHJlZml4KSBvciBldGhl
cm5ldC1wb3J0QDEwIGRvZXMgbm90DQo+IG1hdGNoIHRoaXMgcGF0dGVybi4gSW5zdGVhZCBpdCBt
YXRjaGVzIHRoZQ0KPiAnXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCcgcGF0dGVybiBpbiBl
dGhlcm5ldC1zd2l0Y2gueWFtbCwgd2hpY2ggaXMNCj4gcmVhY2hlZCB0aHJvdWdoICRyZWY6IGRz
YS55YW1sIyBhbmQgb25seSBhcHBsaWVzIHR5cGU6IG9iamVjdC4NCg0KPiBTdWNoIGEgbm9kZSBz
a2lwcyB0aGUgTkVUQyBwb3J0IHNjaGVtYSwgaW5jbHVkaW5nIGRzYS1wb3J0LnlhbWwgYW5kIGl0
cw0KPiB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlLCBhbmQgcGFzc2VzIHdpdGhvdXQgYSB3
YXJuaW5nLg0KDQo+IFNob3VsZCB0aGlzIHBhdGNoIGNvdmVyIG54cCxuZXRjLXN3aXRjaC55YW1s
IGFzIHdlbGw/DQoNCkNvdWxkIHlvdSBhbnN3ZXIgdGhpcyBzYXNoaWtvIHF1ZXN0aW9uPw0K

