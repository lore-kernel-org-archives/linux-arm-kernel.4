Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE04606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubf+32f+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8gvUsiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=; b=ubf+32f+l24G0l
	BpE6818rot0TdzsIZ4v7oB47cgU/hZ1n9m4wp+AJqwesKGITwrA9qmznY8sWcOnq33TCiVPULvxiW
	ETWqzlIQ2zPy8Qf+pAicNu1I62RdznMCPBSnzQQuqRf5x950zHyr8eeKhl7NwERQ52hiYfoQ1wcKP
	0jc7kBYqKszuDBJ5REU3CVTq/fVVeB8B+v0EmRQ3t9zbWbkDeQj4GCvba83v1jetqJZFZB+QXjfhf
	KyL6oGq3QH1ASsDantLbnJNQ6DNdlwtQ/DsXsDuDbvK0Uxh60PjNcd6iN96Lh5FItSZaDkp7p+MQx
	UiDf2x/pfIhhuqb4v7xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4d-0000000BEbD-3VHe;
	Tue, 15 Dec 2026 17:12:23 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW3X-0000000BEOD-0Ij9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:17 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a456f1491so2319288eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354670; x=1797959470; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=K8gvUsiwMzFxq9GGzoF0+7s0qS2D6tQ/QOE5q4UiGJ37nvOWCWw8ArHalgtvf5bVXn
         sK/HaU112RrH/wtCO7zmZETeNexhQ1jloSBIPsktzth9FPrBNtjpPSMSOahj+VB3Pw3n
         MI5Q5ezndZ+8i15fCd006ZRoS96hzwvNN4mWBIX/GEyQJTZiI3YrL31q6dTZbaP66TvO
         jq9KqR6rPS0SQRZWjSBzp0fSlhlZIBj1q29wGb8T03KPI936KrtjuG9cT6QXCpcNMOye
         7Y+JrTK/PtfN5I9x9Mng5RBJkJ7O6iIdVFOpCY4PmQ76c3dWobtpJdeM4x/tRTbs+YD7
         cwWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354670; x=1797959470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MLRZQ4+83JKiA97vkC3Ijmdu0laD2lPVR4erFYschqk=;
        b=tHNKULQEYdjZBDImOv7/dVLZggDJtzg9y7W7hbAVceIU9MpaNXBgBGWRX5DkdXKJb9
         7OZsr3QZr+7iz4QIaVVvtSZiYv+ouzOjFGa7F4MeAL9xF5T4AXtxRdQh0JzPs2HGccbi
         IYgHQyycwa07rDo4XjKDOqLHWhcmBPBAW1xdH9pRGnV+oA7xnTYPLBS1c6kZjAg+knKE
         XUf3eRrvrK/7ZMvdnR8c8TpWTORIpvseRnvFGbbvMn8Ol8LeHmnv4bCkyY+JehLTonSb
         ul8i32eqzCVSVUstR+W6VF5sR1qvMZUtHStf4BcSX+bzMBYFSsjtx68uuq6LzdaPNY2t
         v7ww==
X-Forwarded-Encrypted: i=1; AL+hErHfL3O9sw/bRyIlUjERh/8+n2WMEVdl3RGGjC4Wbltnmk5sB+Nj6tuvP49K/uc3IPF+aTBG1VXldRO4dRnSaysb@lists.infradead.org
X-Gm-Message-State: AB4q+uEXyQDeeHKufUmYCf6D/I4p0+ZLjxwaqe038bMjs7BL4ysSd5xM
	tbSCP+fRP3dRVpS0TwsF+MUuWB1vL+cOHVOmgwSrH2iGKC45VCxbV6kJ
X-Gm-Gg: AZFdTZdp8eR8avgFDKzZV+IpD1N13o4pv1XqK445QJ0808qPVED49MqdpRnGeHogBqs
	1hO+aNj7eoZ6/O+67SlNxxURheX7R1NFb9Htbx14wzocjIyi9YgTalH6hQ07ExhR2rVjhJRcl6h
	lcZPuDTv40v80oVWudiHyFXF0qTQfTlq4Vyu+x+3sst4j4KLGh7p5xzQliePRxCbhXer40rRrAJ
	K7Lv3wESEspbMRdzCpixOV8xdZZMvSuytVXuLSzy6XuUbUnK8q973GGEVEx0Yv3mVL1uE+wwUrr
	iAGehNyaiRfI6Jb32GxskJDrcjM8F4n/jv47FIA7DurAcBDElOcyZd0BFOXMtvdoRSY7Zy9C3QD
	ekKsGEJMo4TQ3Q/9f+nGjQDrzxxezT8BHFHB4GP6Ftk+Q8rkP/0AZi0SjmTJ2tCNVDsueg1/bBC
	kn/8G2i52u+xMtUe2wBP+83zAEjt+iJNLCZ5KNK6g7lzA8dA8NVNShRS0NzQCSiUFHTXv3nK14e
	21uQ2hVAmd2RbMEueDrIhdI0oHyi69tNYwmUaCfWCAMUjy1gskihBqHI/Q9BlVU6gC24R2F9XgI
	14w5zEABMsI0mIyyXUugrwrK84gyzFrkIzZBJKmOLYLZbH7XpiBkAYEWZ+su+tW0J6D4Xq4Uohw
	=
X-Received: by 2002:a05:7301:686:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a40b4f8camr3811036eec.30.1797354669597;
        Tue, 15 Dec 2026 09:11:09 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/5] media: verisilicon: Restore the encoder raw format when its reset fails
Date: Tue, 15 Dec 2026 17:10:46 +0000
Message-ID: <20261215171051.2074901-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-4-07357d84a64b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091203_679154_60F2A710 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 05:00:56PM +0000, Arun Iyengar wrote:
> hantro_reset_raw_fmt() sets ctx->vpu_src_fmt to the default raw format
> before hantro_set_fmt_out(), which fails while OUTPUT buffers exist. A
> CAPTURE S_FMT then leaves NM12 in ctx->src_fmt and YM12 in
> ctx->vpu_src_fmt, and the next job reads the third plane from IOVA 0
> (v4l2-ctl --stream-mmap).

Hi Arun,

This is what I hit on the RK3588's VEPU121 with stock v7.4-rc6: NM12 and
YUYV input faulted in the IOMMU near IOVA 0 on every job and timed out,
with the same v4l2-ctl --stream-mmap. With the series (v7.4-rc6 plus the
laptop's own patches, Sergei Khomenkov's stream-limit v3, then this
series), 1280x720 NM12 and YUYV encode good JPEGs: single frames and
10-frame runs of each, and a 50-frame NM12 run, with no IOMMU fault and
no timeout.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

