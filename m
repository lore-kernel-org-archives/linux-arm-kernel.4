Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76DF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OYYsjgTG;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cbWwElHO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Message-ID:Mime-Version:References:Subject:Cc:To:From:Date:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=kvo6Qf/gSEK2ZWSGx0/DJQsy41YkZNNFdITaWsfr2SE=; b=OYYsjgTGNwoy6s
	SwaQYDOlA68xVyyU+wpoT/c9rtq6jfDkDDq87d6fyuMN1PeLLcQ/2ylj4FulJlQ7N6tdQJPqgEOW+
	Ych8XeDVsCaTURBJTeldMyRqK5VeBgeB/H/78ve+2ii0eeH5juio1ljODWuLNNQndnOsQDMCClyno
	dM5nSirgYD9r7ghAZp0t5pPzcMw2ErFJP19bRyGka3KHoR4XMMExeWbgOy+nuY8W5M+TY04ww6vOG
	RV7eJWaqSAdQeGES1rBwQdIBTytPudG4cARHN8Q2TLPQl4cU6DZYH8ZiakHfNPLJq0Q4VFkqyRC6s
	jtiCbUQI0x9MU87xOoQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ2x-00000005qwd-1NcF;
	Mon, 07 Dec 2026 13:46:27 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ2u-00000005qvs-2YJc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:46:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Mime-Version:Message-ID:
	Content-Type; bh=kvo6Qf/gSEK2ZWSGx0/DJQsy41YkZNNFdITaWsfr2SE=;
	b=cbWwElHOvRUXAtfWo80bbE4KPtBfPBCYesdDbvyTFURmNJOQhCQOc1LMGAgMtk
	Kqls/DRBqyU3qfy9AOCAyTODBh8UJL+yD+Lio0XvZ9fw6DziUCB2S+LpuPcjRkO3
	RSrwlpeR+lIswgr72Gdiiyrwb7m2SebIQgWsWJzmtKeuI=
Received: from sh-lzhao-lap (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9A99uBZr9boXNA--.34951S2;
	Mon, 07 Dec 2026 21:45:34 +0800 (CST)
Date: Mon, 7 Dec 2026 21:45:44 +0800
From: "zl020895@163.com" <zl020895@163.com>
To: mwalle <mwalle@kernel.org>, 
	"William Breathitt Gray" <wbg@kernel.org>, 
	linusw <linusw@kernel.org>, 
	brgl <brgl@kernel.org>, 
	"Petar Stepanovic" <pstepanovic@axiado.com>, 
	"SriNavmani A" <srinavmani@axiado.com>, 
	"Prasad Bolisetty" <pbolisetty@axiado.com>, 
	"Tzu-Hao Wei" <twei@axiado.com>, 
	"Karthikeyan Mitran" <kmitran@axiado.com>, 
	"Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, 
	"Lee Jones" <lee@kernel.org>, 
	andriy.shevchenko <andriy.shevchenko@linux.intel.com>, 
	longzhao <longzhao@ambarella.com>, 
	"Joseph Telaak" <joseph@telaak.dev>
Cc: linux-gpio <linux-gpio@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
References: <20261127145232.814492-1-mwalle@kernel.org>
X-Priority: 3
X-GUID: FA47BE5C-83B0-499E-8729-46070A7AFD01
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[en]
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <202612072145443478518@163.com>
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
X-CM-TRANSID: _____wAX9A99uBZr9boXNA--.34951S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RiGYJUUUUU
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7R6tH2sWuH4oxgAA3U
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_054625_115284_ADE9A335 
X-CRM114-Status: UNSURE (   4.40  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyNyBOb3YgMjAyNiAxNTo1MjoxNyArMDEwMCwgTWljaGFlbCBXYWxsZSB3cm90ZToK
PiAuLi4KVGVzdGVkIHRoaXMgc2VyaWVzIG9uIEFtYmFyZWxsYSBDVjc1IHdpdGggZ3Bpby1wbDA2
MSBjb252ZXJ0ZWQgdG8KdGhlIG5ldyBjcmVhdGUvcmVtb3ZlX2lycV9kb21haW4gY29udHJhY3Qu
IFVuYmluZC9iaW5kIHN0cmVzcyBhbmQKZ3Bpby1oYW1tZXIgYm90aCBsb29rIGZpbmUuCgpUZXN0
ZWQtYnk6IExvbmcgWmhhbyA8emwwMjA4OTVAMTYzLmNvbT4KwqAKQmVzdCByZWdhcmRzIQpMb25n
IFpoYW8KCg==


