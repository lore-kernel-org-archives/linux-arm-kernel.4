Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DC7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYqpITAD;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Roz91iTz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=; b=tYqpITAD+4CROv
	pYOkT34CezXU34tx5D1Vzx9iwVm82yWMw2v6amao1lR9K0gCC3PSucmRPEIgON49qsvBnVfUpCTbO
	rsFEGr0myWA/VKqMBClmrvTL8KHMWEVRa72uE8yR/bAXtwTsvIdmbAIdawV16J2RXiVA9bhZY/Yr7
	Y3Razcn+HtQeMxRt2ld2OObHMdOHQWpKlNMG+NH+fXEQdRw1Y5GHWp+gf/U1rzql20M3gXlr1qzKE
	kM8rTCwkviWVVpUzdXfYCFEtQmc/tn76JLj/VzXGpL0sTGA8XhUrHvhKsCjwMitcxWXt0XWfGdrOT
	WPdSyf4zmTIEOTh2VDbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuV-0000000Gt36-0Hbd;
	Thu, 10 Dec 2026 23:50:51 +0000
Received: from mail-pf1-x463.google.com ([2607:f8b0:4864:20::463])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuP-0000000Gt0i-1Cxr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:50:46 +0000
Received: by mail-pf1-x463.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so119388b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946645; x=1797551445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
        b=SdSuwHIjl6pvirMdscxe8nXwtDceCoAFoExJi/Jf4QBdpNbhx26V+PDjO+/dPF5hpg
         tyWBT/I9U/t6mST6H4t9tXBouF31+idKizgnnKGpImsA7CsNoq9D2Mk3Ao6vG1VsJWqO
         pa9Xw9DKcGmJd2OiTqdeaWTadSJIhpcqHqrUzpBBUykTRT0NhCcSehNrxJOKL7yMkBrj
         VR3UE4QSh/sXuSaM5WINwke75rERdjjVeKlsrWfq1TEDpRYTO2gn83vlVLmS3fDMRQng
         z6lAwE7OrWu1uX9F4GZQef726aA6uCpGnk0Rz5rB4GX198AK6NHTHLyjrBQRf+ejYR1p
         gsoA==
X-Forwarded-Encrypted: i=1; AL+hErFQthughVGNhQDfADX0YjQfjpoFaDHMqiQX/gyxg+fvUKNnD2GPtycO68s7RQ2sAcLnWpNBAWky4PrC+CTE0Fzj@lists.infradead.org
X-Gm-Message-State: AB4q+uGFagLqLHakcFLIU5T3dRSe8qmBKzfGlgCTeos+zRzJNY2YQTcY
	kV0J0BGdCe5vclRHBtAnKuLH5IEkdBZLCNhkx0jskU5sbgSdfcIKfCYDqgbVC2wXSBTvAwoa8Gl
	qQr24p2smtbz8RdM5SqbmUbC/AJ+nNnsRZhBlZqWSLdinAAJeGInrMrqI/R+frLUCRyzPauigfX
	qwK/fba38eu8SRB2CLRZkZeXYqXhlK6iIjhZmHGPtwviTI+8UULUvNLsycNFCvBX8DxDIQvHPtO
	PvxH5zgmbApi0JGyY+LMq3VYo+0rMc5bwE=
X-Gm-Gg: AZFdTZfDgOFiplWQt2gK35U1ciEA9kMbLi4Wtw6rvK7QfF06NhuSxppyXJM2tdN0alx
	DMHVdf544Jt/AWPazKbH3QDRXXNS/QYZI5xWTM0ao1Ymd9OPUZdincUGl0UwV9MMUWfc62SN/0A
	BK1Q2rFX9ckVY3kOrejdTHqaBDgrnphhhdTbmxXH1jyLKD4Ro9uWDrfl0J6oOGqa4oO5k5wgQP6
	us4TfQaXYfdXboUqXim6Jg7ddVjYB02grkMx6QYLoaFSqNqB7tE2G+IWlTCoaav44j5zrC1bZt9
	KwS6Cr79s5R6t6Z3mKGAwO6RAK934JvKS/Kcqrvnox+qxzVdlE5xqVece3qKEn+5qoid6hx3f4b
	s7sCCnuuUw8caZIrT7/pm+p6sww3miO4koEX+tCFOKNQMBeaafeWmpdJ6FcCSNy+O4cMRhCWxQG
	JUKy8XxoZjg9pQQv9T9T+ZPIic6+fYVSyGoIz+fu0YKDM=
X-Received: by 2002:a17:90a:dfcd:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8ba1c2f94mr568718a91.4.1796946644622;
        Thu, 10 Dec 2026 15:50:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b930439fsm265352a91.2.2026.12.10.15.50.44
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so5020151cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946643; x=1797551443; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
        b=Roz91iTz3mLC+hO/MUM3ZR5cXIpWQVXgWdSaoX1uJzam9Q8Difb8OWumc5H+laMAfr
         kuefH96MS5VilViyh9VxEgUruzZC2fXI4ohOseqMG5dAlcF9JDaB4GvDw07RhFFHOxNh
         sFg/BFFcsIFQyY/pAoSieBphCDUlwmbm4uiMA=
X-Forwarded-Encrypted: i=1; AL+hErExIOgHcIv2+Ax0L4MUR3YkaPV5agIcFUoVAe3f96f677ClAMoBzaRdgse3tDz4QxM0NIGHYJrgdAy2ZJ/PsVLZ@lists.infradead.org
X-Received: by 2002:ac8:5a07:0:b0:55c:6662:8f29 with SMTP id d75a77b69052e-55e9907e10amr23358741cf.25.1796946643279;
        Thu, 10 Dec 2026 15:50:43 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55c:6662:8f29 with SMTP id d75a77b69052e-55e9907e10amr23358371cf.25.1796946642734;
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Ho Jie Feng <hjf3108@gmail.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 5/5] Broadcom soc changes for 7.5
Date: Thu, 10 Dec 2026 15:50:20 -0800
Message-ID: <20261210235020.1277655-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155045_330312_F9B0F951 
X-CRM114-Status: GOOD (  10.90  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/soc

for you to fetch changes up to 7e987df82b4e02d4c742dfdf4185593cc0536302:

  ARM: bcm: Send the BCMBCA CFE wakeup SGI directly (2026-12-07 09:47:48 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC changes for 7.5,
please pull the following:

- Linus adds support for the CFE-based SMP bring-up on the BCMBCA
  platforms, with the new brcm,bca-smp enable method, uses it on the
  XG6846B and sends the CFE wakeup SGI directly

- Ho Jie requires cpu-release-addr on the bca-smp secondary CPUs in the
  CPU binding

----------------------------------------------------------------
Ho Jie Feng (1):
      dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries

Linus Walleij (4):
      dt-bindings: arm: cpus: Add brcm,bca-smp enable method
      ARM: bcm: Add CFE SMP support for BCMBCA
      ARM: dts: broadcom: Use CFE CPU bring-up on the XG6846B
      ARM: bcm: Send the BCMBCA CFE wakeup SGI directly

 Documentation/devicetree/bindings/arm/cpus.yaml    | 46 +++++++++++
 .../boot/dts/broadcom/bcm6846-genexis-xg6846b.dts  | 16 +++-
 arch/arm/mach-bcm/Makefile                         |  2 +-
 arch/arm/mach-bcm/board_bcmbca.c                   | 88 ++++++++++++++++++++++
 4 files changed, 150 insertions(+), 2 deletions(-)

