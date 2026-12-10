Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wk8qSIze;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eNuooo50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J0njxkKxNlJAQcVmS9R1Em9r9hE/egvG5WLVfMtUTPc=; b=wk8qSIzeEYon8V
	Elf/PE7oosadBTpwNKt0vlOw1k94UPf4mPr8M8udgC/2kaPnOYYEKaB/kKcSJrWIhmE6O2WathRSR
	MWR1uxy+80QrLAwa8jJ/V7EtGQFn0XOzsbDXROrXjo+U5BLzVz/Re3rx84Isya3TvyEvyRs1y0ZGo
	qfZmciVPz78xYdTs5ftKyYyq8hk2en7VUf1LuViYlpCNx1baOF5NeMse6K2Iou99sctq0aoUibogF
	I1yY+Y5t2TfCiz4L4NgtQo6tYVvK9xdSRAU8LpL4ERxiYbG/34XzTYNgoFy1TCrItLrvjCtLEMeWM
	qSedsBh+rogDt3tyMwRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdU2-0000000F46z-1UGu;
	Thu, 10 Dec 2026 12:42:50 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdTy-0000000F45O-1B8x;
	Thu, 10 Dec 2026 12:42:48 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076940fc;
	Thu, 10 Dec 2026 20:42:41 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: Moudy.Ho@mediatek.com
Cc: mchehab@kernel.org,
	angelogioacchino.delregno@collabora.com,
	matthias.bgg@gmail.com,
	nicolas@ndufresne.ca,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: mediatek: mdp3: Fix potential use-after-free on SCP removal
Date: Thu, 10 Dec 2026 20:42:40 +0800
Message-ID: <20261210124240.149163-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c393f25b64143df0abe0b3e446b63cdba8dd3d54.camel@mediatek.com>
References: <20261107-0d0c29e10a-media-mediatek-mdp3-1@mail.sdu.edu.cn> <c0fc91738531352473bb7c830c4a1b6fb928bf60.camel@ndufresne.ca> <c393f25b64143df0abe0b3e446b63cdba8dd3d54.camel@mediatek.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffa2df903a1kunm295dd14e93157
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUJDVk5DHkNLSxpDTUlNSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eNuooo5009U6uBiK8qWrHkoPAvx7E5ZSMc/cVrSFYURwZfLvKIcg1Q5CcaDLCxU03F24I9MXKLj5Wkr9SnP/AwLUzz4RX2EiBtJ7pJbj82TKoLS1GA6p1J3Cevyf0/iY5Q/3CYGFDK1Bwdgt/376yUqS3crisFH8V2gitTaYGJ8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=J0njxkKxNlJAQcVmS9R1Em9r9hE/egvG5WLVfMtUTPc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044247_271800_F9D9F1C4 
X-CRM114-Status: UNSURE (   6.41  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Moudy,

Thanks for testing this on MT8188. Sorry for the regression.

> MDP3 probes fine. With it, MDP3 never probes and stays in
> devices_deferred.

I missed the distinction between the SCP core node and the device
the driver actually binds to. Please drop v1.

Would it make sense to start with the video node and job teardown,
then handle the link to the SCP cluster in a separate patch? I'd
leave the locking and firmware changes out of that series.

I don't have an MT8188 board here. If that split works for you,
I'll send a smaller v2 for retesting.

Thanks,
Guangshuo

