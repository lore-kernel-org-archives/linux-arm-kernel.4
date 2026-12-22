Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IsV3mbZf;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=mARUPKYn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qZMjuuKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CinCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=; b=IsV3mbZf2Vk9kK
	fTrH1Z0A00WpHTnOzNt7S0cVu1IOTxlW/fxWrtz3/8J2B1fuUgjK+YlpyYOzklM9dwXf3JtAhNo7o
	8vVGDSnTi7vZ/f27ybT8II4blUXZc/tvOrro+v10yug7YvC6phTpW4PBv4ZnIWozc1Ga2Z+uAlAGa
	O2dZjiCXjYO/66wLP7/7l9X6w1jtqADSaZiNYKs9n84SX9qU9a8S+EDN7ujfDITjUItOmsWBqkg9F
	DJ+6SXNsY8dj4d5vGvvill9tBP07Mab4SC0UvvR/4O+Fz68D9bwDZj8Lg3az0owOhWkEFZ/Lh6olv
	7R8ec/R9pUKPXWnf8fHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsY8-00000009mHe-1iWW;
	Tue, 22 Dec 2026 05:36:36 +0000
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsY5-00000009mGk-0a1O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 05:36:34 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id D3E54EC02B1
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:36:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 00:36:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917791; x=
	1798004191; bh=CinCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=; b=m
	ARUPKYnHcwtAZhRfOtmgTLOhEOQwcWnV3RB+ejgUcE8wWJZ7HvPXYEK8kOUVwFSw
	djNWj5L0+TwEQzV8B1OItbcOFE/o+DVevFt4yVQoWtldfkeHXpXwoZyUwvo7OBj/
	ylStOFPNKE4E0jzbRGgHlPUOX8x48aW8SUp1k6WQ9dmHVwYwifgWRhk815rk7pmF
	i6mbMcBaoDL513YUYXAACaQAEVEYshWTwtrD/JWshYyuMw/o3j6c6eUwLd6tMoX/
	iE3ZDEwyfyDFfXH4zJwJg9Vbv8O2z3IzNUeiJqzjBg4Q/4fpwCSVi3W9I4TDl5VJ
	hr9aH8eN6p1EK8pXTHU4g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917791; x=1798004191; bh=C
	inCDuyWsrjIrp8DwK0aWXiV11YpKCMDkFDemUJrmiI=; b=qZMjuuKfyuIx62VhT
	99Wo/nzWaGaXISYTCRv2ePpaj4GW4YlZyLOvOBFCpK2PRY0tespik/SzOAoel4Ip
	xrBK+mtORtW+4R3nSJj+nlBZyonzzHpgO8Kccj9C8nnxKqmUYpEojIOKyW1wZ6t3
	FNhXuP2dIRv0/Ft9aoRM2bu/3cHepwa2JWaqCSh2Ep6uuIKWa8Zxpt4RFlTE2tqp
	C6NBbciH8FxuUOubZVmZkJniDcSPSMl/pOl2v26cWC1Dqc/2oeIyixy+IH717fz/
	IdzCj5xHktPqYo+yzmdjictXkL9owUeJEYDopcK4rmkhfsktdGBXZBSNOOaiwTJk
	4FF3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917791; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:TWBtM1c9b2NIt10BYLSRuzMX7lwH999d1ipLl9GqB1zmvl8
	Ul1CzHuoHWCAnjVAbg2Q6UI0nWFelXZ7g9BVkAWod9T4nzTOFYnS6F8g2BlM3u0M
	BBMMnAQ4COV+LuMQ8S9ZEZazyRf0ZKu4yiCTUYyOKSrrnUwgJN+flNeXVMc+cnIY
	4+jt8gZd3aOfqmtPsgb9B7i13Mf2r0pCa+As1QTtPkL7fxzFIPE5lR04TOEEXBsS
	C6HSTAIGliN+ntbZrwRdwDP9Ps52gQ/9J/kP2FUWN4XOT9SCfDNaLIrfR+M6N/Pi
	7doN9rQkqqVgTFj7OqyZT/iG9nerjV6nE1ubdYw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Gmo1Du8ubwjcuPWfIFEl1RbriZdVVmbGBbvU/1W0Gys=:HBuTeh+XM51WN4MQGsfTkMJHup0vR1XJ1edosceLhPo=;
X-ME-Sender: <xms:Xwwqa1wBA32YRyFGE6SeYAC1PsYG9TWmH1yqJr0uxSKJ4B98pc9pig>
    <xme:Xwwqa-qHtscnlbpjPSxnZcleBHsVTpt4Q5qs5aSp2lvoXwvlG8zsoHlTSLbZcy7QV
    cGI60O38dXwTcGJ3Nml-yl1NP_C8ccvjQ-av7e3SNG-9uV0TlC2Vfls>
X-ME-Received: <xmr:Xwwqa31Yiw7P-CO1J3pLrS5fXQaxk5JjhPWwbL3qoWzBtWrUZzmXGA9m_8OLbj_hO7PURMluvvUjSO7BDGqB99OGYNgjViRT8AddBFYJIw>
X-ME-Proxy-Cause: dmFkZTEjptFSMQNChIt2qBdJWbt98n/FSvtZSFO17O2fWA8zFFtt02N4vOnQ0btcg36Foq
    MN8JD2wqHU8Bbp+uNeoGE93Z+27dO3O0gUHdJvAuGGgVGD1Y0vn6OMeApYC/rfEDce6dLu
    /XobOHdbpHZzMGRthcZq2hi1HtxTyEWXLRvoiPxCLFiwTd11KvESV05OnNQAKml6eJpH9h
    6lVcIxPIc5zilxUMMUjY7xs/eSw7J6HG3tk9dqYhH7ldnxqg3O85C2bizH9LKfGgUReYVY
    fYWXeJGfL+OFqxGsg+rXLrMwI8/KQ0A0tvDgCbodUpla9SICInvnxzql3nhkFq+DoQyxNl
    1XldbOPYeXFvpaUOxsTxYx8nJixZWZT4nXgjHlHTIgQSJN936Ne9WESoE04XH9XQIEPV+6
    JPehGbBd1iSLyP109KiiNuFZiMv0dYL7pAmgvMs7KM3Ew4CYtC2Ct5h5ycDoMPZeFZA/wA
    I0CFZfRp0Ld99bqY0wV1bw93XIInehg2dCiZYtF8yLWU3qIq2UC9P+6komb2UZLldwXtCf
    OD6/pguJcExM4bbcU1E3sLe/9+vyJNDWBtVvoEp9pwxdW0m7jMO0PC8rCvCVMKNO3ivLma
    lQKhTwKD/u6xgcBVCXoJE6JNOTCsjRuGKr6C9df2xCs/TYI9wULDjuEiGtSQ
X-ME-Proxy: <xmx:Xwwqa3B5SZg9WTKBvUh9I73I8DmAdHat7GWR6nNZnRs6ef4AfTOgRA>
    <xmx:Xwwqa4NaUMwWKmSQiKpbIDpR4DsMGwm8iBmPSgueyRqKqXKNP-p9hg>
    <xmx:Xwwqa7QFzueJPwlhFM-pEPb-yJqxiQNU8xInzgt3NWBG0C37D_E_Eg>
    <xmx:Xwwqaw7Ivd-a6kt_it_ScncwgALfxA-Cv9uqjbZflWuQb-amiJaXxg>
    <xmx:Xwwqaz6UvXOYTISJWX4MlJl7NAeHifCQQ-2gHXSngNezaQ-g659L6BNv>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:36:27 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v11 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 18:36:02 +1300
Message-ID: <20261222.reply-v11-08-eintr@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221115702.99742-9-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com> <20261221115702.99742-9-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_213633_277506_AB5D7372 
X-CRM114-Status: UNSURE (   8.64  )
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

Hi Midgy,

My correction on v8 was wrong, sorry. drm_gem_lock_reservations()
returns -EINTR on a pending signal, not -ERESTARTSYS, so the kernel does
not restart the ioctl. The replay comes from drmIoctl() in libdrm.

Could you replace the second paragraph with this in the next version?

    Jobs before it have been queued already, as before. If the error is
    -EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
    in libdrm retries the ioctl with the same arguments and the queued
    jobs run again. Avoiding that needs a two-phase submit (prepare and
    lock the whole batch before pushing any job, as panthor does), left
    as a follow-up.

The code is fine as it is.

Jiaxing

