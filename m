Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249AF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ad+fsCV6;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bXwkBNBO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Message-ID:Date:Content-Transfer-Encoding:Content-Type:Mime-Version:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VaYUOUt8oxKWLUujW70nl+XM+j9MhXluzbWFA+l7igY=; b=ad+fsCV6tfgjqS
	NcKMm5+QxSaD0kWg4y5z1IG4hIRa3oPB0ACRZVzN4wFjBxABLLvw/uSLVF66ICvQ1GiVWV5AbAgQt
	b0Vaq9UYj1Xx3+3tGOhmSE1fV0jjY10FJPoDJWoiCE7fT4iMEmldUIPOEsZ/ByCwXIiA+nKZoYnAU
	oZTtIau9qJF7rQyarhteYiYvkVln2ecl9va9e7QrJ5hvANQpp+yfju/91XMEvSeA+Ovsb+eSsu3we
	q81iu8j4CBgPQwEvewDOQEN6S4ftJli31W8IePV8A7Yl0s1ofYK4832V5Kuah2RcdSrIOJDB82wSt
	HzbtKfvZq2wNaAB5/rSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR7l-00000001H72-13FC;
	Fri, 18 Dec 2026 06:07:25 +0000
Received: from out162-62-57-64.mail.qq.com ([162.62.57.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeR7g-00000001H6a-47ZK;
	Fri, 18 Dec 2026 06:07:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797574036; bh=VaYUOUt8oxKWLUujW70nl+XM+j9MhXluzbWFA+l7igY=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=bXwkBNBOyWDHxJdinrXK4b7ztmYQGrj0au31w7oyDR/BOXOM7strG4kNrg4O3uIdq
	 MA1Lix1DFpaV9oTa/xe6sJeOFn6AfOmqX1EdFS5MSg4Ac4eUh96gcF8MGeBCnoQuWE
	 w2cIriUETKdkRS6m9rJtaUqeN+EWi7do11W7xEI0=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-XMAILINFO: MMvVzQSdFuTpUryc1SxM7G2JNa/SJlc4dU9eG0lQXMPglKS0RPQ/tXSHEQRzjX
	 o68YDDkcKLIZ0jSj9SavAosHzlE0ZQqaFzRTNiZJ7JanDW3LEav0DDHORS96sBZw62OhlUDhzxfkn
	 FeE3VsNtsqPBLwpukkmayDGe5PBYGksfv/b5naND1iI20aBAJIj+hKgqeUIuEXvDULnjNA12YBFx7
	 FwquTLIaqCtmdy5XlW2Dj0vMffmbcVK/sv9AdyjEjgpGl6Ep4T3wljRJa9kx2zmSOzUMjPerRLqjq
	 +1B7Gf7RixTewX0Z3QC+iysLy01kEItHGa980RKJcT2+0OnjKHSoZr6LWbUVJU2WA5iExHlSP5kx2
	 nZj8XG5XB4OGGfckrK1rkKncKZURgShzZGG/b4RV5dJXjeDKeqW/1VS0j3vbr2VwteZjrCJVFmh4l
	 jcdAFjMU03JfS5sQRUAEv6XTaPuvAJCyRvsq1uYy9p0klYZSjTTBB2+Rx9pNypLwY+ObeM5qVa8VE
	 tkQ27hOwlnGMVUR0FC/Y6FK9JFFiX2E5asNJqI1LtZGs5XrauXmLjg2UY8mPKRZpOnGsU5sopoK58
	 r78mbmtUglWxCfUGrFGgVC3urIBbmrggd7b1poo3ttpvYaxyhJ3Qb53EYHPE1qKUv0T5fNFV2fMp3
	 KJGNCULgQgBmmiensGxKZbs+ClUui09UaXuR/ht29A83Y9OWUWY32//1W0uj9df3eidrvdcZ9dgiR
	 eKgTFKOvq4saHgpEjGvf7+EYINtJ5XU4MOCrapjr7UNI9+VmwLhj/P4wwL+tac8cjxcv5edE1KdE8
	 /d+c13Wc7lAskrZ72Q8R+I2QqpGwF0zuYt8mCGGmFoWqmAG47fUPrPmPFfdnOF06SHmNeQ1SY1Ph5
	 HfLeUoQkEmxfAPWKoU6ESKot8G4dP3i3H0XaJd/sTfYoFoJhsZUs0NQdkBmj3/ukDYI/68a257RVM
	 BBGSsRcCPU04n3xr+IgBnM7DlyjdivHDz7OIUWEpg19Kn6eMtKYhnbH0H6gVeSrE1k+6bv8SONbuK
	 P4bI62L5dAS85LgZ8PIFFIOK54l5JnAddpbLmVuOdKJI4Ue/GASYOADA8xC3fOvlzK5MT437fpp98
	 oH4OLZsp1vjHBw==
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
Date: Fri, 18 Dec 2026 14:07:14 +0800
X-Priority: 3
Message-ID: <tencent_6FE2A75F4FD32B8D8B8C5502FF4864401C06@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261216-rockchip-canfd-restart-close-v10-8-5343c16241a2@qq.com>
	<179753141219.3144.5327008314506793874@kernel.org>
In-Reply-To: <179753141219.3144.5327008314506793874@kernel.org>
X-QQ-mid: xmsezb41-0t1797574034tn44nxqg9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220721_544548_DF992486 
X-CRM114-Status: UNSURE (   9.95  )
X-CRM114-Notice: Please train this message.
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

SGksCgo+IElzIGl0IGVub3VnaCB0byByZWxlYXNlIHRoZSBndWFyZCBiYXNlZCBvbmx5IG9u
IHRoZSBUWCByZXF1ZXN0IGJpdHM/IFRoZQo+IHJldHJpZWQgZnJhbWUncyBvd24gc2VsZi1y
ZWNlaXZlZCBjb3B5IG1heSBub3QgYmUgY292ZXJlZC4KClRoZSBvcmlnaW5hbCBkcml2ZXIg
YWxzbyB1c2VkIGEgc2luZ2xlIGVjaG8gc2xvdCBmb3IgdGhlIGZyYW1lIGFuZAppdHMgcmV0
cnkuIFJlcGxheWluZyB0aGlzIHNlcXVlbmNlIHdpdGggbW9ja2VkIGhhcmR3YXJlIHJlcHJv
ZHVjZWQKdGhlIGVhcmx5IGNvbXBsZXRpb24gb2YgYW4gaWRlbnRpY2FsIHN1Y2Nlc3NvciBi
b3RoIHdpdGggYW5kIHdpdGhvdXQKdGhpcyBzZXJpZXMuCgpEcm9wcGluZyB0aGUgbmV4dCBt
YXRjaGluZyBlY2hvIGNvdWxkIHN0YWxsIFRYLiBXaGVuIGVycmF0dW0gNgphY3R1YWxseSB0
dXJucyBhbiBleHRlbmRlZCBmcmFtZSBpbnRvIGEgc3RhbmRhcmQgZnJhbWUsIHRoZSByZXRy
eQptYXkgcHJvZHVjZSB0aGUgb25seSB2YWxpZCBleHRlbmRlZC1mcmFtZSBlY2hvLiBEcm9w
cGluZyBpdCB3b3VsZApsZWF2ZSB0aGUgb3JpZ2luYWwgdHJhbnNtaXNzaW9uIHBlbmRpbmcu
CgpTaW5jZSB0aGVzZSBjaGFuZ2VzIG5laXRoZXIgYnJvYWRlbiB0aGUgc2NvcGUgb2YgdGhl
IHByb2JsZW0gbm9yCm1ha2UgaXRzIGNvbnNlcXVlbmNlcyBtb3JlIHNldmVyZSwgSSBkb24n
dCBwbGFuIHRvIGZpeCBpdCBpbiB0aGlzCnNlcmllcy4KCkJlc3QgcmVnYXJkcywKQ3VuaGFv
IEx1


