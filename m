Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD52606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+5ViXK9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sc1h4z7AivLc/eFjm5xKjrXqB7MzGxkU4NO3nqP6h/U=; b=Q+5ViXK9sbtGWj
	0RZNA5JV6L61X0/s3DeJAUwuUxuxi6glXsk0PcJqTQGC9V25gAeMQ7NJSRtRXNAEtzhOigqQ2wuEs
	EnOPY0Z5SOTsQIKHYyi6BPGgts7Szmfm237YS0IPzZixp9SEK4dchzcj/2mZ1maIwW5XWzobt4cpg
	bZt+NvTfB0XhZMWu3sdcDKELCquib1SsPe9MwUa7VZ+yGm4qeHDfDVNug+DVPryTo1Ygazs8G6cZF
	Xd7JeTEpgkbcu0n+dOyjhjm7L0p3ZdoPCFfR8wGOwQtf64VyhiUKXMy8EFLXBWdk6/ugbZxvdt+RO
	2BSaCimqC1T+MBU+PjIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgguV-0000000EyCp-0PH5;
	Thu, 24 Dec 2026 11:23:03 +0000
Received: from zg8tmtu5ljg5lje1ms4xmtka.icoremail.net ([159.89.151.119])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgguO-0000000EyBZ-2qk3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:23:01 +0000
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwDHLCiEAC1rTq91AA--.45299S2;
	Thu, 24 Dec 2026 19:22:44 +0800 (CST)
Received: from WIN-B62RPRBL2BM.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwFXWBAC1rObINAQ--.65283S3;
	Thu, 24 Dec 2026 19:22:41 +0800 (CST)
From: Zhu Ling <zhuling2709@phytium.com.cn>
To: maz@kernel.org
Cc: Zhu Ling <zhuling2709@phytium.com.cn>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/1] irqchip/gic-v3: Preserve SPI state across hibernation
Date: Thu, 24 Dec 2026 19:22:33 +0800
Message-ID: <20261224112233.10625-1-zhuling2709@phytium.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261024144720.113165-1-zhuling2709@phytium.com.cn>
References: <20261024144720.113165-1-zhuling2709@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwFXWBAC1rObINAQ--.65283S3
X-CM-SenderInfo: x2kxzxlqjsliuz6sx5pwlxzhxfrphubq/1tbiAQASAWsqz80D+wABso
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=zhuling270
	9@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU8nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_032256_714718_6DB6CE2F 
X-CRM114-Status: UNSURE (   5.60  )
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc,

I wanted to follow up on the v2 hibernation patch. So far I've only
observed this failure on chained SPI 189 on the Phytium E2000Q.

Could PPIs, SGIs or LPIs run into a similar problem after restoring a
hibernation image? If they can, would you prefer this series to cover
them as well, or should any fixes for those go in separately?

Thanks,
Zhu Ling


