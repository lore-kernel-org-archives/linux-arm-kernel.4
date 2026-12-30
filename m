Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=luwYjH9L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W+IQmXFaFeyrggm17xK5jpPKHYy/glNA2wYyAMx9ZE0=; b=luwYjH9LvxDuxg9SKMAd6JD+Is
	leNDv0dAfOrR+RsnEd5WtJzAFE+HSbjm9WddGmZRCFgzTlX6YDuohNB85H/L1wW9B2LNhE7bskcAX
	Rig87Cq0ZbG0hiLgNgpR+E33OfWcI3bQDGNMlrk8wfSiXDgnNoie+bxGmQf7an/gAKlCkSTlGGWEa
	c3Atf8BsjDSkmZP5meH6wMU+/LEDvLfJAJokw2l8Z4wLPglajuH97L1OiJM87Nqolz3vDUTT7YFrt
	pXaMdtzZljOXPn8i+UpW0D17lmcwR5FvSpleIhV+8eZUw+AvI4jGVSsXFj16CLlIGZnY4ib5MobZd
	4tKzJJ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirke-00000005V5O-0E0s;
	Wed, 30 Dec 2026 11:21:52 +0000
Received: from mailgw.kylinos.cn ([124.126.103.232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirka-00000005V4x-3lRh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:21:50 +0000
X-UUID: 296bc95c044311f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:af73016d-0adb-40f8-983c-275587f15bae,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:af73016d-0adb-40f8-983c-275587f15bae,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:a4a10994c19c7df4536c0250ec5c2e9d,BulkI
	D:2612301534069EXAQ656,BulkQuantity:1,SF:17|19|66|78|81|82|83|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:
	40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BR
	E:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 296bc95c044311f29a56ed5b684f684d-20261230
X-User: zhangminghui01@kylinos.cn
Received: from [127.0.1.1] [(123.119.146.167)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 536616381; Wed, 30 Dec 2026 19:21:30 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev-bot+sashiko@kernel.org
Cc: radhey.shyam.pandey@amd.com, suraj.gupta2@amd.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 linux-arm-kernel@lists.infradead.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: xilinx: axienet: fix ethtool stats buffer overflow
In-Reply-To: <179861603202.2435140.15249522542620579111@kernel.org>
References: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
 <179861603202.2435140.15249522542620579111@kernel.org>
Date: Wed, 30 Dec 2026 19:21:27 +0800
Message-ID: <179862968763.51732.18165181705207285127@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_032149_616116_B988D6FB 
X-CRM114-Status: UNSURE (   3.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review.

I agree that both callbacks need to check XAE_FEATURE_STATS.
V2 adds these checks. The separate DSA issue is outside the scope
of this patch.

pw-bot: cr

