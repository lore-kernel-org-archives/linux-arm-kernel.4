Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E94F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QtS3rqYD;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ftgzFVw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Message-ID:Mime-Version:References:Subject:Cc:To:From:Date:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=yxbWGES3B+cf47NK7ZhaMv9E3ehPSjArNaHCYxyEqN0=; b=QtS3rqYDe0hZA8
	EUnPqxi4QqEy0jxYhvA1mc8VYw1fbyCWKoiPOAkzyso18DeAC4ICWAEjFtDlLovTkTNKoiRG8SSmU
	wDsQYJBUUA+8C7PZ6CPLygSQJxPVn+LTjVDt4L3Iw+4H+tZUvpIZBmrIMFe5nw+BC9z18Q1sDP3qR
	Ju2piX5BxD0uGxjmK4YfWcC7Gpv/AOFBVohHYySlv8qXcnrjdI3DpHZOS7KAzDamBTDUm5M8v4N7o
	HaKKywJZk8yKr2f8e/M50uM7RLEQW4IyoVJqkgMQuAzBR7XELpebWrVu2/xtOvON4eWgFR2WErRZE
	EQ19STYXk6K1VlH+jGtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRCe-00000008pT1-21gS;
	Tue, 01 Dec 2026 16:59:40 +0000
Received: from [117.135.210.5] (helo=m16.mail.163.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRCa-00000008pS1-41ev
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:59:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Mime-Version:Message-ID:
	Content-Type; bh=yxbWGES3B+cf47NK7ZhaMv9E3ehPSjArNaHCYxyEqN0=;
	b=ftgzFVw/cZ1PjAtF5nZMs4JYpS+j9u+ZBRUHh+fB5pwRKfIH48h77f3rpmY7kv
	g0R6UUIMBjAz9DxV6O/0ZXg0nVH5zG5RzE1ef6vk1Rn3E+JV31AvyG+UAfqWDavN
	8oRbtEYbROsbvfc4fD1siX4RLsn9WtLMz8K2YkiRzMGfY=
Received: from roberpc1 (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAXnNjj_A5rgTWcKw--.2587S2;
	Wed, 02 Dec 2026 00:59:16 +0800 (CST)
Date: Wed, 2 Dec 2026 00:59:15 +0800
From: "roberhu001@163.com" <roberhu001@163.com>
To: jernej.skrabec <jernej.skrabec@gmail.com>, 
	wens <wens@kernel.org>, 
	samuel <samuel@sholland.org>, 
	linux-sunxi <linux-sunxi@lists.linux.dev>
Cc: robh <robh@kernel.org>, 
	krzk+dt <krzk+dt@kernel.org>, 
	conor+dt <conor+dt@kernel.org>, 
	mripard <mripard@kernel.org>, 
	devicetree <devicetree@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>, 
	linux-sunxi <linux-sunxi@lists.linux.dev>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
References: <20261129172027.2410-2-roberhu001@163.com>, 
	<quIurHd-R0WRtNR-ot2NWA@gmail.com>
X-Priority: 3
X-GUID: 74063672-02EB-4B5F-A2DC-AE03F9425E2E
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.375[cn]
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <202612020059155300100@163.com>
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
X-CM-TRANSID: _____wAXnNjj_A5rgTWcKw--.2587S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFW5GF18Xr13Zry7GF48JFb_yoW5Zr47pF
	ZakF18tFWFqw1a9397W3WxCr15XryUXa1YkFWDXr92qrs8CF1FgrsIkwn09a4UAr48ZFWF
	9F409w1Fkr1vv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRPfH8UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6AbWcmsO-OasdwAA3u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085937_482097_309288F9 
X-CRM114-Status: GOOD (  15.54  )
X-Spam-Score: -1.1 (-)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmVybmVqLAoKVGhhbmsgeW91IGZvciB0YWtpbmcgdGhlIHRpbWUgdG8gcmV2aWV3IHRoaXMg
c2VyaWVzLgooUmVzZW5kaW5nIGluIHBsYWluIHRleHQgYXMgbXkgbW9iaWxlIGNsaWVudCBhY2Np
ZGVudGFsbHkgaW5jbHVkZWQgYW4gSFRNTCBwYXJ0IGVhcmxpZXIuKQoKVGhlIE1SLURIVjMgVjEu
MCBpcyBhIGNvbW1lcmNpYWwgZW1iZWRkZWQgYm9hcmQgbWFudWZhY3R1cmVkIGFuZCB1c2VkIGlu
IENoaW5hICh3aXRoICJNUi1ESFYzX1YxLjAiIHByaW50ZWQgb24gdGhlIFBDQiBzaWxrc2NyZWVu
KS4gQmVjYXVzZSBpdCBpcyBhbiBPRU0vQjJCIGJvYXJkIGRpc3RyaWJ1dGVkIGRvbWVzdGljYWxs
eSBpbiBDaGluYSByYXRoZXIgdGhhbiBzb2xkIG9uIGludGVybmF0aW9uYWwgRW5nbGlzaCByZXRh
aWwgd2Vic2l0ZXMsIGl0IGRvZXMgbm90IHNob3cgdXAgb24gR29vZ2xlIHNlYXJjaC4KCkkgaGF2
ZSB1cGxvYWRlZCBhIGhpZ2gtcmVzb2x1dGlvbiBjbG9zZS11cCBwaG90byBvZiB0aGUgcGh5c2lj
YWwgUENCIGhlcmUgZm9yIHZlcmlmaWNhdGlvbjoKaHR0cHM6Ly9maWxlcy5jYXRib3gubW9lL25t
NWdtYy5qcGcKCkFzIHNob3duIGluIHRoZSBwaG90bywgdGhlIGV4YWN0IG9uYm9hcmQgY29tcG9u
ZW50IG1hcmtpbmdzIGFyZToKLSBQQ0IgU2lsa3NjcmVlbjogTVItREhWM19WMS4wCi0gU29DIChV
MSk6IEFsbHdpbm5lciBWM3MgKFI0MDU0QkIgMjc0MSkgd2l0aCAyNE1IeiBtYWluIGNyeXN0YWwg
KFkxKSBhbmQgMzIuNzY4a0h6IFJUQyBjcnlzdGFsIChYMSkKLSBTUEkgTkFORCBGbGFzaCAoVTYp
OiBXaW5ib25kIDI1TjAxR1ZaRUlHIChXMjVOMDFHViwgMUdiaXQgLyAxMjhNQiBTUEkgTkFORCBj
b25uZWN0ZWQgdG8gU1BJMCkKLSBTZXJpYWwgQ29uc29sZSAoSjEyKTogMy1waW4gaGVhZGVyIGxh
YmVsZWQgUlgwIC8gVFgwIC8gR05EIChVQVJUMCkKCklmIGhlbHBmdWwsIEkgY2FuIGFsc28gYWRk
IHRoZXNlIGhhcmR3YXJlIGRldGFpbHMgaW50byB0aGUgY29tbWl0IG1lc3NhZ2UgaW4gdjIuIFBs
ZWFzZSBsZXQgbWUga25vdyBpZiB0aGlzIGxvb2tzIGdvb2QgdG8gcHJvY2VlZCB3aXRoIHRoZSBy
ZXZpZXcuCgpCZXN0IHJlZ2FyZHMsClp1bnlpIEh1CgoKcm9iZXJodTAwMUAxNjMuY29tCgoKCsKg
CgoKCkZyb206wqBKZXJuZWrFoGtyYWJlYwoKCgpEYXRlOsKgMjAyNi0xMi0wMcKgMDI6MzgKCgoK
VG86wqBDaGVuLVl1IFRzYWk7IFNhbXVlbCBIb2xsYW5kOyBsaW51eC1zdW54aQoKCgpDQzrCoFJv
YiBIZXJyaW5nOyBLcnp5c3p0b2YgS296bG93c2tpOyBDb25vciBEb29sZXk7IE1heGltZSBSaXBh
cmQ7IGRldmljZXRyZWU7IGxpbnV4LWFybS1rZXJuZWw7IGxpbnV4LXN1bnhpOyBsaW51eC1rZXJu
ZWw7IFp1bnlpIEh1OyBadW55aSBIdQoKCgpTdWJqZWN0OsKgUmU6IFtQQVRDSCAxLzJdIGR0LWJp
bmRpbmdzOiBhcm06IHN1bnhpOiBBZGQgQWlMaWFuIE1SLURIVjMgYm9hcmQKCgoKRG5lIG5lZGVs
amEsIDI5LiBub3ZlbWJlciAyMDI2IG9iIDE4OjIwOjI2IFNyZWRuamVldnJvcHNraSBzdGFuZGFy
ZG5pIMSNYXMgamUgWnVueWkgSHUgbmFwaXNhbChhKToKCgoKPiBBZGQgdGhlIGFpbGlhbiB2ZW5k
b3IgcHJlZml4IGFuZCBkb2N1bWVudCB0aGUgTVItREhWMyBWMS4wIGJvYXJkCgoKCj4gY29tcGF0
aWJsZSBzdHJpbmcuCgoKCsKgCgoKCkJlZm9yZSBnb2luZyBpbnRvIHJldmlldywgd2hlcmUgY2Fu
IEkgZmluZCBhbnkgaW5mbyByZWdhcmRpbmcgdGhpcwoKCgpib2FyZD8gR29vZ2xlIGRvZXNuJ3Qg
ZmluZCBhbnl0aGluZy4KCgoKwqAKCgoKQmVzdCByZWdhcmRzLAoKCgpKZXJuZWoKCgoKwqAKCgoK
PgoKCgo+IFNpZ25lZC1vZmYtYnk6IFp1bnlpIEh1IDxyb2Jlcmh1MDAxQDE2My5jb20+CgoKCj4g
LS0tCgoKCj7CoCBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvYXJtL3N1bnhpLnlh
bWzCoMKgwqDCoMKgwqAgfCA1ICsrKysrCgoKCj7CoCBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwgfCAyICsrCgoKCj7CoCAyIGZpbGVzIGNoYW5n
ZWQsIDcgaW5zZXJ0aW9ucygrKQoKCgo+CgoKCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9hcm0vc3VueGkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9hcm0vc3VueGkueWFtbAoKCgo+IGluZGV4IDI4NDM3YzQ3YWMwMS4uZjkx
YzdmNjE1OWYwIDEwMDY0NAoKCgo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9hcm0vc3VueGkueWFtbAoKCgo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9hcm0vc3VueGkueWFtbAoKCgo+IEBAIC01NzksNiArNTc5LDExIEBAIHByb3BlcnRp
ZXM6CgoKCj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC0gY29uc3Q6IGFsbHdpbm5lcixtazgwOGMK
CgoKPsKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogYWxsd2lubmVyLHN1bjdpLWEyMAoK
Cgo+wqAKCgoKPiArwqDCoMKgwqDCoCAtIGRlc2NyaXB0aW9uOiBNUi1ESFYzIFYxLjAKCgoKPiAr
wqDCoMKgwqDCoMKgwqAgaXRlbXM6CgoKCj4gK8KgwqDCoMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBh
aWxpYW4sbXItZGh2MwoKCgo+ICvCoMKgwqDCoMKgwqDCoMKgwqAgLSBjb25zdDogYWxsd2lubmVy
LHN1bjhpLXYzcwoKCgo+ICsKCgoKPsKgwqDCoMKgwqDCoMKgIC0gZGVzY3JpcHRpb246IE1TSSBQ
cmltbzgxIFRhYmxldAoKCgo+wqDCoMKgwqDCoMKgwqDCoMKgIGl0ZW1zOgoKCgo+wqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCAtIGNvbnN0OiBtc2kscHJpbW84MQoKCgo+IGRpZmYgLS1naXQgYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwKCgoKPiBp
bmRleCA1NDcxYTA2ZjkzZjEuLjgwMzE1ZmQ4NjBiOSAxMDA2NDQKCgoKPiAtLS0gYS9Eb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwKCgoKPiArKysg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdmVuZG9yLXByZWZpeGVzLnlhbWwK
CgoKPiBAQCAtNzYsNiArNzYsOCBAQCBwYXR0ZXJuUHJvcGVydGllczoKCgoKPsKgwqDCoMKgwqAg
ZGVzY3JpcHRpb246IEFlcm9mbGV4IEdhaXNsZXIgQUIKCgoKPsKgwqDCoCAiXmFlc29wLC4qIjoK
CgoKPsKgwqDCoMKgwqAgZGVzY3JpcHRpb246IEFFU09QIEVtYmVkZGVkIEZvcnVtCgoKCj4gK8Kg
ICJeYWlsaWFuLC4qIjoKCgoKPiArwqDCoMKgIGRlc2NyaXB0aW9uOiBBaUxpYW4KCgoKPsKgwqDC
oCAiXmFpcm9oYSwuKiI6CgoKCj7CoMKgwqDCoMKgIGRlc2NyaXB0aW9uOiBBaXJvaGEKCgoKPsKg
wqDCoCAiXmFsLC4qIjoKCgoKPgoKCgrCoAoKCgrCoAoKCgrCoAoKCg==


