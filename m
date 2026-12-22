Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C4C606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nOLeCWU;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=ew4zNZut;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HnBj52fK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sKN/c/QCHaZ04+gZ/cDctZN/QwPytZcJ+fuGriiEmWw=; b=3nOLeCWU4nKwkn
	DkuYLHoeemXbvFrYIJC94TQ0ape6Ora9opCqAan0G3jZtny2/SxlFvhwyYEaaTtpwZjn/fUX1ea80
	0QhbBvm2u1dZ4w1OApLfcROJA8dk3en1SLc2b5119ABiubVQUcEraQYqsA6sZNemtPif4L9CJmeOB
	3bK+RPD6h0R2433EYKawauBjWSiVgLNhb0cf6mslEiiAIjLgJQpkkGvUQqvpejFktBtNmxe/nPVew
	cU/oa0wyXzFUKbUC+UjUWx/kGsWl45U4NJOhDsVsLrJ0P6wIQDw8L6n5Nj/bIge+TgpRW8AL33Zj9
	4R4V1V7/li7EpO4gU2Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsYb-00000009mPj-2JUi;
	Tue, 22 Dec 2026 05:37:05 +0000
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsYY-00000009mOx-3xRA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:37:04 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 1A974EC02A6
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:37:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 00:37:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917821; x=
	1798004221; bh=sKN/c/QCHaZ04+gZ/cDctZN/QwPytZcJ+fuGriiEmWw=; b=e
	w4zNZutDGEqdjWIJS8mc1/fBojio9ECJEhS6+sneYwVmj+tdO0i8es1aaqV5XL7r
	vbx+acEv8CTDrh+//LprT+Ys8ZcFccs0atbDeu7eiqQvNpPvaweh3dIzVJ4zpwAG
	xcyBOdW7jQEf5ssESBx4HchGgLolWJHIh+/2anW9AcknzHKlr2h3uex1OJYpgRTU
	HNXTnKwg8NzR+GcpfJXrXRShwkil/3yRDn7A9biiAwe+Pe1LlabAu4LsD/m+Ydzo
	VIFZELvNrYJTaw1HTQPwUgM4+9kTQpkvHkIDh8tcGKvXVUcjzfZLayLb+YsbZ6QS
	xlrOCCYSPCa6fqYJmCCng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917821; x=1798004221; bh=s
	KN/c/QCHaZ04+gZ/cDctZN/QwPytZcJ+fuGriiEmWw=; b=HnBj52fKGpgbFgwmX
	eiEWI69P6fLo8VhpQZ09jmCLR47Imm84p/MwBSOHkNz3Lu9Q1F6pbyTqRCbbd/EZ
	ZCqzSAQ3GC4dagrWIlr6t6Csv5SWc234RbeXUK3gBw37gic68YB5AdzM38lRt2Gn
	VJz69+sJCaUuSqmRpKmu8W9Ifk2ZTsILXzqLwdWkDhUMLu5jwodvmZvaYpEvDzOj
	gsqvyIK9rf9/ZHu/3vCxANAfBRYg80DEIAzKlGd8UOjek5Z6kee9j5EUIQYNTgAD
	q/MbiiTy+qdCK7v9LJxLzTcAE1sQMzTftMS5wmM9B9IeksTJ1EmfZjx3SfTG+X8z
	SL5ZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917821; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:GIAqiS9Hrs+K3q/peBvx3YbcQGMOrRstQOTbKwJc/ZDwwUl
	Lgm28qdwxU2fS47lA7JUgXFwDUFTdokhiI0bxXwumrOvwwAsM43JWpPUfl/oxQX3
	uwbrndu9SXUYTfjwKrcq3eZENHvTNbB1cpC+yJDkdDWqoP25ajn7lZq6uePoOUTO
	INybJRUqLHNob+bmCvMQlIdhpSNFDWSBs5m+WIVAnZUf9VL9LWJahxoPRztWc5a5
	V5SMCqoODumSYAvZq5ALpeZO1CqFYu9OZWKn0kVhNMMC2dcLzr71B3yWZpyfb9cA
	WizmNaiJLE+yTkC2sQLWd+ELcSD+x61nSMl3E1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:R4rv8JmpIZl944yXNsvgky9XWNm9UjDmm16a1snRIJ0=:sKN/c/QCHaZ04+gZ/cDctZN/QwPytZcJ+fuGriiEmWw=;
X-ME-Sender: <xms:fQwqa67cb-r0q83ZiS_uCQL3pPKCCI-wMa_ycPfMQ4RJ-oXqlrcnWA>
    <xme:fQwqa0DbCOl4yKAKSCd3AsyLRdXSxpTWpZ_H9YXAzTf-7ePmr1y8C794W4plT20oJ
    2WusXLM6iPUxaEP2cqziQrqDyhwVVNHoU4nOr1PuEM1kKIoBrIhm925>
X-ME-Received: <xmr:fQwqaw7v9VPAGRu89jzaRI9i0qJioffyi2GRSYb7gkNWke1hC93e3nYCByVCGIdDA4m87V0ajMLi0aLwr4kZCKH7N1PBOVbpynorxrFEEQ>
X-ME-Proxy-Cause: dmFkZTFuhZnPc0uRJE3+b8OTlsYDAKq1NVRNSWoLMTzJvbyPGuWC1DfUfcrzEMGOhcjIc/
    +j1Cn18TqZbu4JtCBff1VM3/Yokqqs/noKOknltmPwSdbKTr26sQfiCkJkAGziHhMT9uSB
    wbquLUO30YR81or/QhCsyyM9QkcM5BawUJTpnr2BmKD5dGlVNEE7T5vJfI0YrCJLQimUA5
    6NVgc8HO5VN5uX0tei8aT2RN2BcR6baCHg8wrmeaXo34mYISGB0s3Qrl7g7mkEbW8JDtQh
    R1TW0rJgm4fBgrNzkjvRotIrf36rzAShRP2fsuou1WqMkaWIPCblZLXfa0bG0bsZO7zZN5
    hqwQsbF/p6fZz5i4yAnVdwrzjUSn2X/XDLFPZ7expElZzHxcbmEsmRgc5i8jYmre4ybTrQ
    0keZ1xDAb/CUPBnYlx2c1nF5SQ7LYf17zxthZd0Vu/0bcJ7M7Q0cvU/aIUhfNeRDuclpvn
    DA7dqYZXZDFnk1Cj2q892LsjTiNeShkwxr77ZnuAdQ0hnMUWf6dqGdoOaeETuH/6WwPyue
    zP8w/pF68xJYuQpzD+VIRLhzxaD9vgYlim9RW4R+yA3Znzwn2D90U5q94zTMjuREMVr9Hl
    pcSXmco2zzbTTkI0Ru7CdlM6TfURRAjF8aa8MvX0uial+MRwxsKcNWunOHXQ
X-ME-Proxy: <xmx:fQwqa9v8K-bLVA4Irqj7S_TiV6QpKIYLTxLGqubFNktklYgQVtGQMw>
    <xmx:fQwqa16PMqWtatngxCJ3DCvCqQWkeEuVZ31nblzmo1QEUtE6DmkZEg>
    <xmx:fQwqax2EKAZtAqgmDOBKg-xd71IhpVCJiAL6BJFMhWWxxOrgMrHxvQ>
    <xmx:fQwqa4jBWCqIQMJ6UY-8Xe5g8kac72_c3LjzFHTXvxXNAtiDVfVfOA>
    <xmx:fQwqayeh_IU-H0Khrx1KRkD0hIMMFzuY15zJwEY89x7Jz0FYqvTpduvN>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:36:57 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Anton Sovetov <anton.sovetov@gmail.com>
Cc: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	heiko@sntech.de,
	tomeu@tomeuvizoso.net,
	ddrake@baylibre.com,
	sidong.yang@furiosa.ai,
	chaoyi.chen@rock-chips.com,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/rockchip: Disable paging on banks that still page before a force reset
Date: Tue, 22 Dec 2026 18:36:33 +1300
Message-ID: <20261221.reply-iommu-banks-anton@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CANLiQWot44KOq8A8dQGt0JNoX=BvH2T+HryMEV05qC6iLydidA@mail.gmail.com>
References: <20261123235154.315460-1-gahing@gahingwoo.com> <CANLiQWot44KOq8A8dQGt0JNoX=BvH2T+HryMEV05qC6iLydidA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_213703_053784_FD3571DC 
X-CRM114-Status: UNSURE (   8.08  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anton,

Sorry for the slow answer.

On the RK3576 the MMU fails first, and only after a job timeout, which I
force in the test. I have not seen a job that never runs there without
one. As you found, this patch does nothing for a single-bank MMU.

I have never recorded bit 0x10000 in INT_RAW_STATUS, so I don't know
what it is.

Your symptom looks like what I found on an RK3566 (TaishanPi 1M). It
counts the command stream in single entries, while rocket programs it in
pairs, as on the RK3588, so the PC fetches only half of each task. With
that changed, a 1x1 convolution went from a 524 ms timeout to 0.6 ms
with correct output. The fix is 6/9 of Midgy's series, worth trying on
your board:

https://lore.kernel.org/all/20261221115702.99742-1-midgy971@gmail.com/

Jiaxing

