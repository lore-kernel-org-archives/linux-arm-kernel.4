Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE054606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OjSbRNpd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG2oxNan
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=; b=OjSbRNpdorToHCUgNhUtoF1QPv
	UqWV6tg5P3fUXXQeGrIAJc9nb9TCTMSTZZyiFFeCq08Rwt4l62n17d+njRVj9RYtLP7JiimrH7b78
	yRuVVbMP10e94gBzXIA8LP+u0sf44Y7ID8zdARn1nEZbVoo8uMdOuXc72PlfR1jJtZxFaQLk0A4iI
	Gj6/w4nJghLggFXpBi/Eg48CRNG0M8mgdis38K6dRfOmH6NSXN4oZqVRbsfzaxytAxN5UN9JDWUrf
	N4+R+jM/qJVpVeIu0V2WTXIgit1oif4gyFlDxgX43D9OWApEi0zyA5XYMhX2GMA5oUaBph0pvhnBG
	8QvCNGWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwq-0000000CA3S-08xQ;
	Wed, 09 Dec 2026 13:43:08 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHwn-0000000CA29-0GsM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:43:06 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so631789a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823784; x=1797428584; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=zG2oxNanli1W/KlAyAaUmsaBAUad27Lghk8S2pAE5XTHzRGk047fyTW9Pn8FH4lcAO
         VbssseGG2mz3FDRjAwbHDsegZw60JWY7T0PKpyQJuIIu2uLnoPY+7U0RXwSFp9tMeXq6
         KIiNSxb4RQqnDyJ1+uawTJlD2B1cvOmzsg8kgElYQTn5QDoFN+JlukRYbfdE/9xsj8/5
         twTtXgcJlDLdMBNYMO6OyjBiXOAKRIlX+vlOazoH0uCesEkCyFSMJjl9snT+LEwnaElp
         yoNnxjuapdNkxfW0atMuu+AMGQMIbkdtjm4QFUJbzHlTavvIUJnJahcagtiQ4Q1M5Gjs
         f9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823784; x=1797428584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=FSTvTNpd4uy2BKaz0BZF5kqYkA7uVqjbZunS7hujaRYtJ/SrO1JOwrdY5475mKh81R
         7X1XKuIZ/2e6NkpLPqja5FSz/jlRs+uqy2v+EuQKpiHsj+ky6UqFzGZLvJM9yIc7rnJZ
         wXI4c5wJ5oP7FkydqxJqDk5w3gMrdjNhEeGbLn/SM6jMRFBwbmrppGIqEwu2y1JwgUbW
         WUGFk4NQ1rP2WyqhOLbDI1M2asQXkPO66szb+CWmrdg6qEHPCtgfoBPs5zU1Rp3NUoVF
         SKAnJMx3WBg3deZEnSO/0UmSCDpqRjOWN/KOKMwnxlVV+AonMVrqyrCCcENybT+2dY8f
         m+kA==
X-Forwarded-Encrypted: i=1; AL+hErEr71d0lwI0D2QDXaZ9wYtOdChhKxdHByv+YCXDuTwEKF4qm65ro4NXje+ul7E2NScWVBZI8eJjR8Qky69K2gQR@lists.infradead.org
X-Gm-Message-State: AB4q+uFOjXtb+KKjsaJkcPrVdHpG7P+zPQDQZahMN72n8fpqH/aWU8Wt
	IMFf2ueTmzU4/R4fAl/jgjVgXeEaAu12m2ycSRKkyMEHqYYD1qVuVj43
X-Gm-Gg: AZFdTZce2mSaNzfiUTwrVus7dsTXbCWBhQtKkaBTQukddw2jrn6QicMQk1vZRPVTJpu
	Jky9qpd8doU8SQc+JOjhy20ePxtpmapF38nzCkJbR4jKHJ1HyJAQnpVA/BWbnRexERe7QEDaSs+
	1Btq9r4Mn45qAd1ahSMjSiCxMf48MNUHSgk1JSNpLlWi+B9OzAAzkMLAEx+wRzX0yzR4DU+Iqsu
	FUZtX4GW+GAgl2/4IYnJbYrnQf7XY+W1gN7iexnYafFM2qIegavmIsJBS9ENEaQqs9/UUcwY1G6
	Q6hRQolvgt4DcuLeWo6sjjrpPZStBYCdL9KlfeUZHAJuHytXSSUVrGqDKfqnfoAb6i/UfpBpdD4
	YpyAYe+mv4CDjD8vzH+exUMmbaJHvagiI+I8wOyTEbdd5lp7Hbni9g9aG7UokA7vATtK427x+Of
	JQJdUK4UfEanZyC0V0DMBF4CtY/e6JdvVvIMNaJPLtJiH7SbUTw6SAAMSFi6eBQZ5d7NIqvntIC
	KZJ8PeKwEUhhRzxo14eCbDkE7PLeA3EgO3HOuiP8QiL8wQxiIOPrnp0eKodWz6o1rAuozTFDLqn
	xNFJqkzgg/OSy4Fz+RyP6Dei08FdnZ58tv1t7n0+2BbrX9QrHwnWzfMMcv4SXk7h9SlDqMX07Gx
	Z0wUO2UkcgoK2Cyn1fDM3TagXwAHTJizFwbkWzIlGQn7S+d4cYHFu9demiWEhzTBN
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr3129648a91.57.1796823783715;
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/3] spi: Fix and simplify runtime PM resume error handling
Date: Wed,  9 Dec 2026 21:42:46 +0800
Message-Id: <20261209134249.28957-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054305_103405_0F13FF1F 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes and simplifies how drivers/spi handles a failed runtime PM
resume, by replacing pm_runtime_get_sync() with
pm_runtime_resume_and_get(), one patch per pattern:

  1. an error path that returns without dropping the usage counter,
     leaking it
  2. error paths that call pm_runtime_put_noidle() before returning
  3. setup callbacks that ignore a failed resume and access the
     controller registers anyway

Patch 2 does not change behaviour: the usage counter ends up balanced
as before, the code just no longer has to undo a failed get by hand.
Patch 3 makes setup return the error instead of touching a controller
that may be unclocked or unpowered.

The patches and this cover letter were prepared with the help of an AI
coding assistant (Claude).

Yiwei Lin (3):
  spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
  spi: Use pm_runtime_resume_and_get() to simplify error handling
  spi: Handle runtime PM resume failures in setup

 drivers/spi/spi-fsl-espi.c     |  5 ++++-
 drivers/spi/spi-nxp-fspi.c     |  2 +-
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi-rockchip.c     |  5 ++++-
 drivers/spi/spi-rspi.c         |  5 ++++-
 drivers/spi/spi-s3c64xx.c      |  5 ++++-
 drivers/spi/spi.c              |  3 +--
 7 files changed, 22 insertions(+), 15 deletions(-)

-- 
2.34.1


