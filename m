Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3770606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbJrD4RG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H4kDwrn3BWpJnzU91Sgv8kNL9Ec/IEuBDKabKfkh850=; b=zbJrD4RGkBPPiSfHMclE0GlFlK
	yvzGvk3h4ZpUQoTAIlAMIEWFie6WheJmJULn6/Uz8teQmSkSxjulJYpAtg+vTGIoYPC8ksgJLBj9Q
	fFuob//SGEIiNnhEL324kZPaBk+dpYYHQQVpKAva/LlqkPMXSqi6qTfQBQRGQT/LFPRSU8dhI38IR
	3YowA91/ItujeWQGXvLUgjfjHCNROoPtIeh82zG2Tb0fLZM6Rk/+iG4+Ts1XEq0Q1NJ1M+iuvpbeg
	avMSvqJBl0kJqAWZdK/bWCY5BqYadm2H6jrXUPIhL+UjfjXoBJ9mRVcGq47jFW1aZGt+at7KqgrK3
	8xj2j7+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxjc-0000000DQDl-42QP;
	Thu, 03 Dec 2026 03:43:52 +0000
Received: from outboundhk.mxmail.xiaomi.com ([207.226.244.123])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxja-0000000DQCc-1Yfw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:43:51 +0000
X-CSE-ConnectionGUID: 69fbTSsJQpKzHXBGAn9sXw==
X-CSE-MsgGUID: NlW4Qp26QS63jFdQSjZm3Q==
X-IronPort-AV: E=Sophos;i="6.27,247,1786982400"; 
   d="scan'208";a="197661483"
From: =?utf-8?B?5r2Y5Lia5oiQ?= <panyecheng@xiaomi.com>
To: "sudeep.holla@kernel.org" <sudeep.holla@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] firmware: arm_ffa: Pass buffer size to partition info get
Thread-Topic: [PATCH] firmware: arm_ffa: Pass buffer size to partition info
 get
Thread-Index: AQHdgthesRfBr4xSqUu/jksXuHxKrQ==
Date: Thu, 3 Dec 2026 03:43:42 +0000
Message-ID: <51d3c8a1125e4465b386ef52ae4926e0@xiaomi.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_194350_850117_C009E2EF 
X-CRM114-Status: GOOD (  11.12  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpGcm9tOiBwYW55ZWNoZW5nIDxwYW55ZWNoZW5nQHhpYW9taS5jb20+DQoNCg0KZmZhX2luZm9f
b3BzLnBhcnRpdGlvbl9pbmZvX2dldCgpIGNvcGllcyB0aGUgcGFydGl0aW9uIGRlc2NyaXB0b3Jz
DQpyZXR1cm5lZCBieSBGRkFfUEFSVElUSU9OX0lORk9fR0VUIGludG8gYSBidWZmZXIgcHJvdmlk
ZWQgYnkgdGhlDQpjYWxsZXIsIGJ1dCB0aGUgaW50ZXJmYWNlIGdpdmVzIGl0IG5vIHdheSB0byBr
bm93IGhvdyBtYW55IGRlc2NyaXB0b3JzDQp0aGF0IGJ1ZmZlciBjYW4gaG9sZC4gIFNpbmNlIEZG
LUEgdjEuMSB0aGUgY2FsbCBtYXkgcmV0dXJuIG1vcmUgdGhhbg0Kb25lIGRlc2NyaXB0b3IgZm9y
IGEgVVVJRCBzaGFyZWQgYnkgc2V2ZXJhbCBwYXJ0aXRpb25zLCBzbyBhIGNhbGxlcg0Kc3VwcGx5
aW5nIGEgb25lLWVsZW1lbnQgYnVmZmVyIGNhbiBoYXZlIHR3byBvciBtb3JlIGRlc2NyaXB0b3Jz
DQptZW1jcHkoKSdkIHBhc3QgdGhlIGVuZCBvZiBpdHMgb2JqZWN0Lg0KDQoNCkFkZCBhIG51bV9w
YXJ0aXRpb25zIGFyZ3VtZW50IGNhcnJ5aW5nIHRoZSBudW1iZXIgb2YgZGVzY3JpcHRvcnMgdGhl
DQpjYWxsZXIncyBidWZmZXIgY2FuIGhvbGQgYW5kIHJldHVybiAtRU5PU1BDLCByYXRoZXIgdGhh
biBvdmVyZmxvd2luZw0KdGhlIGJ1ZmZlciwgd2hlbiB0aGUgZmlybXdhcmUgcmVwb3J0cyBtb3Jl
IHBhcnRpdGlvbnMgdGhhbiBmaXQuDQoNCg0KVGhlcmUgYXJlIG5vIGluLXRyZWUgdXNlcnMgb2Yg
cGFydGl0aW9uX2luZm9fZ2V0KCkgdG9kYXksIHNvIG5vIGNhbGwNCnNpdGVzIG5lZWQgdXBkYXRp
bmc7IHRoZSBmbGF3IGlzIGxhdGVudCBpbiB0aGUgZXhwb3J0ZWQgaW50ZXJmYWNlLg0KDQoNClNp
Z25lZC1vZmYtYnk6IHBhbnllY2hlbmcgPHBhbnllY2hlbmdAeGlhb21pLmNvbT4NCi0tLQ0KUmVz
ZW5kOiB0aGUgaW5pdGlhbCBjb3B5IHdhcyByZWplY3RlZCBieSB0aGUgbGlzdCBzZXJ2ZXI7IGl0
IG1heSBoYXZlDQpyZWFjaGVkIHRoZSBhZGRyZXNzZWUgZGlyZWN0bHkuDQoNCg0KIGRyaXZlcnMv
ZmlybXdhcmUvYXJtX2ZmYS9kcml2ZXIuYyB8IDcgKysrKysrLQ0KIGluY2x1ZGUvbGludXgvYXJt
X2ZmYS5oICAgICAgICAgICB8IDIgKy0NCiAyIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkNCg0KDQpkaWZmIC0tZ2l0IGEvZHJpdmVycy9maXJtd2FyZS9hcm1f
ZmZhL2RyaXZlci5jIGIvZHJpdmVycy9maXJtd2FyZS9hcm1fZmZhL2RyaXZlci5jDQppbmRleCBh
ZThjYzNhMmIuLmIxYzU1OTYxOCAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvZmlybXdhcmUvYXJtX2Zm
YS9kcml2ZXIuYw0KKysrIGIvZHJpdmVycy9maXJtd2FyZS9hcm1fZmZhL2RyaXZlci5jDQpAQCAt
MTE0NSw3ICsxMTQ1LDcgQEAgc3RhdGljIHUzMiBmZmFfYXBpX3ZlcnNpb25fZ2V0KHZvaWQpDQog
fQ0KDQogc3RhdGljIGludCBmZmFfcGFydGl0aW9uX2luZm9fZ2V0KGNvbnN0IGNoYXIgKnV1aWRf
c3RyLA0KLSAgc3RydWN0IGZmYV9wYXJ0aXRpb25faW5mbyAqYnVmZmVyKQ0KKyAgc3RydWN0IGZm
YV9wYXJ0aXRpb25faW5mbyAqYnVmZmVyLCBzaXplX3QgbnVtX3BhcnRpdGlvbnMpDQogew0KIGlu
dCBjb3VudDsNCiB1dWlkX3QgdXVpZDsNCkBAIC0xMTYwLDYgKzExNjAsMTEgQEAgc3RhdGljIGlu
dCBmZmFfcGFydGl0aW9uX2luZm9fZ2V0KGNvbnN0IGNoYXIgKnV1aWRfc3RyLA0KIGlmIChjb3Vu
dCA8PSAwKQ0KIHJldHVybiAtRU5PRU5UOw0KDQoraWYgKGNvdW50ID4gbnVtX3BhcnRpdGlvbnMp
IHsNCitrZnJlZShwYnVmKTsNCityZXR1cm4gLUVOT1NQQzsNCit9DQorDQogbWVtY3B5KGJ1ZmZl
ciwgcGJ1Ziwgc2l6ZW9mKCpwYnVmKSAqIGNvdW50KTsNCiBrZnJlZShwYnVmKTsNCiByZXR1cm4g
MDsNCmRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L2FybV9mZmEuaCBiL2luY2x1ZGUvbGludXgv
YXJtX2ZmYS5oDQppbmRleCBlNzFkODNlZTAuLmJhMDZkMzY2MyAxMDA2NDQNCi0tLSBhL2luY2x1
ZGUvbGludXgvYXJtX2ZmYS5oDQorKysgYi9pbmNsdWRlL2xpbnV4L2FybV9mZmEuaA0KQEAgLTQ3
MCw3ICs0NzAsNyBAQCBzdHJ1Y3QgZmZhX21lbV9vcHNfYXJncyB7DQogc3RydWN0IGZmYV9pbmZv
X29wcyB7DQogdTMyICgqYXBpX3ZlcnNpb25fZ2V0KSh2b2lkKTsNCiBpbnQgKCpwYXJ0aXRpb25f
aW5mb19nZXQpKGNvbnN0IGNoYXIgKnV1aWRfc3RyLA0KLSAgc3RydWN0IGZmYV9wYXJ0aXRpb25f
aW5mbyAqYnVmZmVyKTsNCisgIHN0cnVjdCBmZmFfcGFydGl0aW9uX2luZm8gKmJ1ZmZlciwgc2l6
ZV90IG51bV9wYXJ0aXRpb25zKTsNCiB9Ow0KDQogc3RydWN0IGZmYV9tc2dfb3BzIHsNCi0tDQoy
LjM0LjENCg0KDQojLyoqKioqKuacrOmCruS7tuWPiuWFtumZhOS7tuWQq+acieWwj+exs+WFrOWP
uOeahOS/neWvhuS/oeaBr++8jOS7hemZkOS6juWPkemAgee7meS4iumdouWcsOWdgOS4reWIl+WH
uueahOS4quS6uuaIlue+pOe7hOOAguemgeatouS7u+S9leWFtuS7luS6uuS7peS7u+S9leW9ouW8
j+S9v+eUqO+8iOWMheaLrOS9huS4jemZkOS6juWFqOmDqOaIlumDqOWIhuWcsOazhOmcsuOAgeWk
jeWItuOAgeaIluaVo+WPke+8ieacrOmCruS7tuS4reeahOS/oeaBr+OAguWmguaenOaCqOmUmeaU
tuS6huacrOmCruS7tu+8jOivt+aCqOeri+WNs+eUteivneaIlumCruS7tumAmuefpeWPkeS7tuS6
uuW5tuWIoOmZpOacrOmCruS7tu+8gSBUaGlzIGUtbWFpbCBhbmQgaXRzIGF0dGFjaG1lbnRzIGNv
bnRhaW4gY29uZmlkZW50aWFsIGluZm9ybWF0aW9uIGZyb20gWElBT01JLCB3aGljaCBpcyBpbnRl
bmRlZCBvbmx5IGZvciB0aGUgcGVyc29uIG9yIGVudGl0eSB3aG9zZSBhZGRyZXNzIGlzIGxpc3Rl
ZCBhYm92ZS4gQW55IHVzZSBvZiB0aGUgaW5mb3JtYXRpb24gY29udGFpbmVkIGhlcmVpbiBpbiBh
bnkgd2F5IChpbmNsdWRpbmcsIGJ1dCBub3QgbGltaXRlZCB0bywgdG90YWwgb3IgcGFydGlhbCBk
aXNjbG9zdXJlLCByZXByb2R1Y3Rpb24sIG9yIGRpc3NlbWluYXRpb24pIGJ5IHBlcnNvbnMgb3Ro
ZXIgdGhhbiB0aGUgaW50ZW5kZWQgcmVjaXBpZW50KHMpIGlzIHByb2hpYml0ZWQuIElmIHlvdSBy
ZWNlaXZlIHRoaXMgZS1tYWlsIGluIGVycm9yLCBwbGVhc2Ugbm90aWZ5IHRoZSBzZW5kZXIgYnkg
cGhvbmUgb3IgZW1haWwgaW1tZWRpYXRlbHkgYW5kIGRlbGV0ZSBpdCEqKioqKiovIw0K

