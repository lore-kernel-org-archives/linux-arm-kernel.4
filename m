Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97608606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WVbsJIqt;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MpXkJ5aw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=; b=WVbsJIqt0Y2FZa
	pjQkr8MFWq/Fh12FW24AibRQVRWP2bQOqTrf2IuNFcWhBX5KfCSsDjPmVamh7HDV6fzjwR+m9gyQC
	5xz6eQ0ib1wNws788ua/nrC5zlkZkqAUP/6s5yKheYqS+Nn3PHvyzesrYNeHF0m4Zchoj55SivVJm
	oarWNkXvackNVEWL6NNBD3oONlmrlADvWjz1C0rwsr0pbkQJrrTY/AXI9bG9gbk+OSZyLNPyrzLtQ
	ndt2cqZyNBg8vF49dhK2Aj+BfOCirCWxQBJHT3T8Wr6HyywrbEGk8N3J+CPOyqckOoGnq68877jK1
	wisUoLkRUA9i8//w7epw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacoS-00000006kgV-1vOW;
	Mon, 07 Dec 2026 17:47:44 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacoP-00000006kg9-222T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:47:43 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2178487a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:47:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665660; x=1797270460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=;
        b=FR37Mul247RDMOKwOZz1rOiUrDi6c5tN+h+MUwPj2aOVQk1Z8j2RLepCZRDv4ZbLw7
         2jpQ/OFFTPAq83+nIeu5mpEssZDeU33QLiRmX6sUAcwuuKeDM7pbcDGmY/fBwkEjx4Qt
         K3W9Q5zohHxIXe/MrAKg3f/pcqrYjtZJrSLIw+2XTPAp/whepyx1mSjKuYiCC9EaVh/r
         FTp80HWkMQJF3d7tyxMoE4Q8vTbPh58RMV+1h0o8c5JA8YK7EfpCxj9JZc8xbvq5ikjX
         1aNVW0ypYSyQODI0XNAthsFQxQUZROhBggBheEDKC/QbU6gTJ3sEOaUmZ4QVTwGhGrva
         JTMQ==
X-Forwarded-Encrypted: i=1; AL+hErEAEk5Ou7xiCzAfVnRjZEpnfzIY3RVPp2X7phU3w121YF7yaOMo3VG6T2NpSxEtPl8NSsepLNgI9+L8viNx2nqg@lists.infradead.org
X-Gm-Message-State: AB4q+uGlocU+6g+JLqqp0Q6kZCaqcldbIxrKPS3jQUTll0HIed3VTI2g
	NHQDIm3y0srwrPcArxf7rcW1t48PVEFzsIKM8DkxGKfYI1YL00P4kC584BvMeWHmzZBKhrAu/uz
	PU17X+NWdnzS0hj/NabiS3QiK1iSRXll1VD0sOSxnQIEYynMrGn3HdiZ6+vlqkr5Z+eKdr5MBc4
	kN1TNZsqi+Y0cPO0pjAOHDrZAoGFcdn50xchflVsQU/PS/2CD7G8nhyT3ZhRdkmVAbjz1IXSrYy
	4JkdxL5/VPFM0UOS4Z33elyDrhniupwDO8=
X-Gm-Gg: AZFdTZd7GeYs5Tr1zVO8fANRdc81qAuuLdpmUiJwllyfKGC/8jSY+zlIwcuEIiRCSZM
	3HQvXS7KbKJBatcp5i/4y4yyqOoxUo8veKRwmfIB7CKLKU01VO5YseEK8XtrXMv19VAEKoaCn6V
	qLHVjeFz8o8DfAsnH/gzYFds7YScLSSiOZFe79rk9D3Kq6tiINkiG8bwsDQoXH0LDyUx/mk0ErN
	gfoDisUJ0MqkPRuYJWBV/PntfYa3pRD23CZYOwz0nER7MybWZ1bQcK4/mbWyxauq4wILVAA/Gn3
	Lf7A3F1b8Dl1IpvXXkb2AYOKJKLbtcO5FWBuO7fHKt/W+DxL9IU2DGkLprLYmEXjgAVb2SnrFo9
	OSUoTvBQJ1TjvGUbNB3hK/wbqo73YVrJt/MxDUs6PIzMZQ50T2mwwC0oq0+XGULEakNkIvB+YEO
	S5vTROD+DozYMKeebhGnxY94UJ3cjYjxMOq2hQrVdX
X-Received: by 2002:a17:90b:3ec8:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b5e0680de6mr10613618a91.31.1796665660150;
        Mon, 07 Dec 2026 09:47:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bca8e81sm44247a91.3.2026.12.07.09.47.39
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:47:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1050401b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665658; x=1797270458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhNnr7c6W1z1XCiBALWQaDF6kH8jMNYu+xufxsCtmOU=;
        b=MpXkJ5awRIjDPNQd8AJZk+VePJ+TCXft/trOeUsdzhKTR7dH3xJxHhbWyKNhsz7nJr
         kYLpANKTmSfc/k7kZrtcuYftLyc5HW3p+QmEJhxdHKPeeQquRYbt4VJIdqhlgLXEYPRx
         OP6ws3rxkXqJmlVDJfTUu2Lvu99r8P8w5YgL0=
X-Forwarded-Encrypted: i=1; AL+hErGyL6MJ+ON+X0eok1mAcYr46hGDfaB9kEIgbBh6bTSK5qqQqaENL+5zOFb/gwFv9a8ReYMinRh+xE435++ojQLK@lists.infradead.org
X-Received: by 2002:aa7:9221:0:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8dfdd760805mr5051738b3a.52.1796665658377;
        Mon, 07 Dec 2026 09:47:38 -0800 (PST)
X-Received: by 2002:aa7:9221:0:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8dfdd760805mr5051720b3a.52.1796665657945;
        Mon, 07 Dec 2026 09:47:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm6443948b3a.18.2026.12.07.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:47:37 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Ho Jie Feng <hjf3108@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Mon,  7 Dec 2026 09:47:35 -0800
Message-ID: <20261207174736.764085-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
References: <20261205080738.1477219-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094741_546387_AA5F66B1 
X-CRM114-Status: GOOD (  10.71  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Sat,  5 Dec 2026 16:07:36 +0800, Ho Jie Feng <hjf3108@gmail.com> wrote:
> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.
> 
> CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
> property description to match.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/soc/next, thanks!
--
Florian

