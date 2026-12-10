Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4fn04JQZ;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BcG+t7nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iLh66Mt5tLhYOCVShAlUvhUTwVOzCLHjxjvI1UpPpbU=; b=4fn04JQZm7+WJPh4jWavjJZsOX
	kVkAcFKNgHYerDgzo3xgFmbPNsAB/VP1JrlW88fTgDYVGyhkWSBTfFtHHK1qz/KO1Fo0OzPxqnDYU
	QWxfjwZjOEtFPDoE2MC4cUk/xKuJrKZu1AHiV2eBsoHFHLs6xPFt8S1MoCjFVMmq8WozcXVggkFyb
	5fLcK4eOmaSgw4byU2cGY7nLIlQJWbGOT92TTwdXGGtNo1ueDUHxVCcY0zjID2aM6ll2Ivtj+HHb6
	3mkUdHQz37CQ1ofjU21FKt/uPlr+9qtiJqN7zI2d4FTRrWz1s4lPiOURzVQNgOcVpm67eh3tKQTiW
	x0o+KM9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTy-0000000Eouv-3Xse;
	Thu, 10 Dec 2026 11:38:42 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTv-0000000Eosv-0X72
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:38:42 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751f401;
	Thu, 10 Dec 2026 19:38:34 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: samsung: Unwind EINT setup on probe failure
Date: Thu, 10 Dec 2026 19:38:31 +0800
Message-ID: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fbf7d0703a1kunmea708dff8fb74
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhlMVkNDTxpOTE1NHh0YSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BcG+t7nusin/LRn2EtKsZvbX9WQ8nd8U3jBU1K+HPFLmrMqR/mKjmbXvJTnMrjrboVklCqzvPBeqG8WMQ0IWjPBOM56KCffkGM5YIACdeDHYtP/6LjzfADa6PHBG9bpOfkSGGPjyaG/WQ/5Ps9uy+7klrnnjJePuhJNoFXg+kJ0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=iLh66Mt5tLhYOCVShAlUvhUTwVOzCLHjxjvI1UpPpbU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033840_127515_6DC9419C 
X-CRM114-Status: UNSURE (   3.80  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Detach the chained handlers before freeing their data, then remove
the S3C64xx EINT0 mappings and domains.

Guangshuo Li (2):
  pinctrl: samsung: Detach chained IRQ handlers on probe failure
  pinctrl: s3c64xx: Remove EINT0 domains on probe failure

 drivers/pinctrl/samsung/pinctrl-exynos.c  | 10 ++--
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 34 +++++++++----
 drivers/pinctrl/samsung/pinctrl-samsung.c | 62 +++++++++++++++++++++--
 drivers/pinctrl/samsung/pinctrl-samsung.h |  5 ++
 4 files changed, 90 insertions(+), 21 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

