Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB101606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+H8+yqi;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O5rr0hHaL9FbyHSxlhuzh6O36t565UC85sJy1SQoIRI=; b=B+H8+yqi/YuulR
	nNLg9nvQ0PVDD1lf2E7P4YVf7J4nQm5lQTbr+QMEZbwR0ksplL9pRvKG0mnMRu0tj0TfAwpTnE+fv
	VsU+LX38TnopDZrTHShkxOaBkDPH9Q0i8XSgDCpQoazOiMFb7F7Z/ijpkDhzqeOXoN6CF0rMSPA+b
	SGfQWl3mVugo2AUxPCvNNXj/FvHdbSMaWuUo4mOtU75N6Q4GeIzNTAf+x12QwTQlc3m54hQZbXZXw
	O7h9QC/yYFZiH3+5JUQ8msQrg2qq9Tv9g9RnIqGiLM77sVqwvEp5MhTJLdzscX2+QHaYeiQV3uhFJ
	c3VE+WbgbvwSaW+WmL9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Bo-00000005eIo-0Huw;
	Mon, 30 Nov 2026 18:33:24 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69b-00000005cnk-3p9H;
	Mon, 30 Nov 2026 18:31:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063465;
	bh=VgapIyMcSEB9jqoR/CzcotryKSjo+WjI79eMBcistCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VZ4CAiYzs2pYI0Q+FAQdC8t+RtJoon6siSaCXDMvmfrLBB0bhLZbYrF8OA6u3xhCB
	 kh3k+St3RnDinzf5RtWKVzzbovpgb63SnbClpDWfOAQbbIzOuNIeKdFH2azksHYB4e
	 yeTwkgjFFh9lIVR+KKK4EakrHl5SI709g0dLo000RuJNJo5ltjJg1uSIan2Fm75O0k
	 HQkjjI2h4RiqdQsmn+rfKcEr2Pwgf0wKAetlUMWvn3rfNaJqmnYslZLVLZFy3T4xXr
	 P/r9dtGpSnnT7qhXcbliAh9OFFtgcEG1ZDq0fr6MsKJC/WlUJmctciVhSLTKN/TgXk
	 0zSy6odRTxVeg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9553C17E151D;
	Mon, 30 Nov 2026 19:31:00 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joseph Liu <kwliu@nuvoton.com>,
	Marvin Lin <kflin@nuvoton.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev
Subject: Re: (subset) [PATCH v2 0/6] media: Use devm_of_reserved_mem_device_init()
Date: Mon, 30 Nov 2026 13:29:44 -0500
Message-ID: <179606297686.348956.5101815177909265989.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
References: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103114_542779_E4851ACD 
X-CRM114-Status: GOOD (  10.77  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Sep 2026 01:36:57 +0530, Mukesh Ojha wrote:
> Several media drivers manually manage reserved memory lifetime by calling
> of_reserved_mem_device_init() in probe and of_reserved_mem_device_release()
> in remove. Drivers that fail to release on every error path between the two
> calls leak the reserved memory region until the driver is unloaded.
> 
> devm_of_reserved_mem_device_init() was recently introduced to tie the
> release to the device's devres lifetime automatically. Convert the affected
> media drivers to use it, removing the manual release calls and any wrapper
> devres actions.
> 
> [...]

Applied, thanks!

[6/6] staging: media: cedrus: Use devm_of_reserved_mem_device_init()
      commit: 0948cdb2ebfd7359f9f670341e003017a7323ce5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

