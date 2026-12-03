Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E548606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2xUAYZNu;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CupcHkOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:
	Content-Type:Content-Transfer-Encoding:References:In-Reply-To:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l2jEkbY5M333tI92RZ+UyyCHWza0tSh/MRDtgZxEDHo=; b=2xUAYZNuvHv17j
	f/OpC8N6VgCtDgnRxIl+W6vm+hZdzlLUVQ6jvHoXeutd4cbGKbekyU/SY8V2Fd/TFuX1RtRU91p6j
	j7sZJJw5CQGyUHGiCK61N2QXlES3CuUFTz9aWQroQEBcbXdJa0h5pX4oJtHk1wta3RC7Ab3AfnDWB
	+tZk93Umg6IEtqyufJWKJaqW3nOeH/ZE1iMGMAoOVUCUQfGmJiTjxMhxUsKmOZNhFaBm/Hc5C1DEj
	nka3R4Ec6NTSWwrx7DOzK2+fvLPby1LJahUyNf9F8V6llJqcv2GV9GP0WjFQw6pmcqtfGX1gOywe9
	Ll3CuKCFxTHQHWGhlQFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvuI-0000000D9sc-3S5M;
	Thu, 03 Dec 2026 01:46:46 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvuG-0000000D9rj-17Do
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:46:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=l2jEkbY5M333tI92RZ+UyyCHWza0tSh/MRDtgZxEDHo=; b=C
	upcHkOXQLUQt/QrXiey4dej1Vc5R27UewnXpkPsWyh05fltGp5r/mTGDPYVLwvxH
	w9POIdoxR2SJaPcMKX1ODk5GPc4m099wDYSch732o424dg8HiFkmjxy+1kRQR0p9
	sqy13n2r87RBwjSD9+Xrt3VRGXKbGibM6Mu7TBb4Vg=
Date: Thu, 3 Dec 2026 09:46:24 +0800 (CST)
From: "Ju Nan" <junan76@163.com>
To: "Lee Jones" <lee@kernel.org>
Cc: "Antonio Borneo" <antonio.borneo@foss.st.com>,
	"Linus Walleij" <linusw@kernel.org>,
	"Maxime Coquelin" <mcoquelin.stm32@gmail.com>,
	"Alexandre Torgue" <alexandre.torgue@foss.st.com>,
	linux-gpio@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re:[PATCH 11/12] pinctrl: stm32: Protect irqmux restore with
 hwspinlock during resume
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
 <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
X-NTES-SC: AL_Qu2SBP6dvUsj4iiebekamk0bg+49W8Gzs/gu2YZSc+4EhCfq8yEGWEVcAGr46+CAEhyUujy8fhFW+sFdW6VlHShcatYt6UF788qLDG+5CA==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <5b7dec9d.16c0.1a23994d4ed.Coremail.junan76@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: aSgvCgD3NxzwyRBr4Mt4AA--.687W
X-CM-SenderInfo: pmxqt0ixw6il2tof0z/xtbC0xCNP2sQyfChWQAA3L
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_174644_742152_CD0EBBF5 
X-CRM114-Status: UNSURE (   6.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgoKCgoKCgoKCgoKCgoKCgpBdCAyMDI2LTEyLTAyIDE3OjMwOjA1LCAiTGVlIEpvbmVzIiA8bGVl
QGtlcm5lbC5vcmc+IHdyb3RlOgo+Rm91ciBJUlEgbGluZXMgc2hhcmUgZWFjaCAzMi1iaXQgRVhU
SSBtdXggcmVnaXN0ZXIgaW4gU1lTQ0ZHLCBhbmQgb24KPmhldGVyb2dlbmVvdXMgbXVsdGktY29y
ZSBTb0NzIChzdWNoIGFzIFNUTTMyTVAxKSB0aG9zZSByZWdpc3RlcnMgYXJlCj5zaGFyZWQgd2l0
aCBhIHJlbW90ZSBjb3Byb2Nlc3Nvci4gIFdoaWxlIHN0bTMyX2dwaW9fZG9tYWluX2FsbG9jKCkK
PnNlcmlhbGlzZXMgcmVnbWFwX2ZpZWxkX3dyaXRlKHBjdGwtPmlycW11eFsuLi5dKSB3aXRoIGJv
dGgKPnBjdGwtPmlycW11eF9sb2NrIGFuZCBwY3RsLT5od2xvY2ssIHN0bTMyX3BpbmN0cmxfcmVz
dG9yZV9ncGlvX3JlZ3MoKQo+dXBkYXRlcyBwY3RsLT5pcnFtdXhbb2Zmc2V0XSBkdXJpbmcgcmVz
dW1lIHdpdGhvdXQgYWNxdWlyaW5nIGVpdGhlcgo+bG9jaywgcmlza2luZyBhIHJlYWQtbW9kaWZ5
LXdyaXRlIHJhY2Ugd2l0aCB0aGUgY29wcm9jZXNzb3IuCj4KPkFjcXVpcmUgcGN0bC0+aXJxbXV4
X2xvY2sgYW5kIHBjdGwtPmh3bG9jayBhcm91bmQgdGhlIGlycW11eCByZWdpc3Rlcgo+cmVzdG9y
ZSBpbiBzdG0zMl9waW5jdHJsX3Jlc3RvcmVfZ3Bpb19yZWdzKCkuCj4KPkZpeGVzOiBlMmYzY2Yx
OGMzZTIgKCJwaW5jdHJsOiBzdG0zMjogYWRkIHN1c3BlbmQvcmVzdW1lIG1hbmFnZW1lbnQiKQo+
Q2xvc2VzOiBodHRwczovL3Nhc2hpa28uZGV2LyMvYnVnL2xpbnV4LWY0MjhhMjVlLTM0MmQtNGU4
MS1iZGJhLTA5NDhjZmY2YzIyZAo+Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPlNpZ25lZC1v
ZmYtYnk6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4tLS0KPiBkcml2ZXJzL3BpbmN0cmwv
c3RtMzIvcGluY3RybC1zdG0zMi5jIHwgMjAgKysrKysrKysrKysrKysrKysrKy0KPiAxIGZpbGUg
Y2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj5kaWZmIC0tZ2l0IGEv
ZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYyBiL2RyaXZlcnMvcGluY3RybC9z
dG0zMi9waW5jdHJsLXN0bTMyLmMKPmluZGV4IDAxYzhhNjQ2ZDlhMC4uODk3ZGE1ZmFmYWY0IDEw
MDY0NAo+LS0tIGEvZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYwo+KysrIGIv
ZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYwo+QEAgLTIwOTQsOSArMjA5NCwy
NyBAQCBzdGF0aWMgaW50IF9fbWF5YmVfdW51c2VkIHN0bTMyX3BpbmN0cmxfcmVzdG9yZV9ncGlv
X3JlZ3MoCj4gCQkJcmV0dXJuIHJldDsKPiAJfQo+IAo+LQlpZiAocGluX2lzX2lycSkKPisJaWYg
KHBpbl9pc19pcnEpIHsKPisJCXVuc2lnbmVkIGxvbmcgZmxhZ3M7Cj4rCj4rCQlzcGluX2xvY2tf
aXJxc2F2ZSgmcGN0bC0+aXJxbXV4X2xvY2ssIGZsYWdzKTsKPisJCWlmIChwY3RsLT5od2xvY2sp
IHsKPisJCQlyZXQgPSBod3NwaW5fbG9ja190aW1lb3V0X2luX2F0b21pYyhwY3RsLT5od2xvY2ss
Cj4rCQkJCQkJCSAgICBIV1NQTkxDS19USU1FT1VUX01TKTsKPisJCQlpZiAocmV0KSB7Cj4rCQkJ
CWRldl9lcnIocGN0bC0+ZGV2LCAiQ2FuJ3QgZ2V0IGh3c3BpbmxvY2tcbiIpOwo+KwkJCQlzcGlu
X3VubG9ja19pcnFyZXN0b3JlKCZwY3RsLT5pcnFtdXhfbG9jaywgZmxhZ3MpOwo+KwkJCQlyZXR1
cm4gcmV0Owo+KwkJCX0KPisJCX0KPisKPiAJCXJlZ21hcF9maWVsZF93cml0ZShwY3RsLT5pcnFt
dXhbb2Zmc2V0XSwgYmFuay0+YmFua19pb3BvcnRfbnIpOwo+IAo+KwkJaWYgKHBjdGwtPmh3bG9j
aykKPisJCQlod3NwaW5fdW5sb2NrX2luX2F0b21pYyhwY3RsLT5od2xvY2spOwo+KwkJc3Bpbl91
bmxvY2tfaXJxcmVzdG9yZSgmcGN0bC0+aXJxbXV4X2xvY2ssIGZsYWdzKTsKPisJfQo+Kwo+IAly
ZXR1cm4gMDsKPiB9Cj4gCj4tLSAKPjIuNTYuMS45MTEuZzg4M2Q4YmNiMjAtZ29vZwoKSGkgTGVl
LAoKQ2FuIHdlIGRvIHRoaXMgd2l0aG91dCBob2xkaW5nIGAmcGN0bC0+aXJxbXV4X2xvY2tgID8g
c2luY2UgYHBjdGwtPmlycW11eF9tYXBgIGlzIG5vdCB0b3VjaGVkLgoKUmV2aWV3ZWQtYnk6IEp1
IE5hbiA8anVuYW43NkAxNjMuY29tPgoKVGhhbmtzLApKdSBOYW4KCg==

