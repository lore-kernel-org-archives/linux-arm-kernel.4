Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B816606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ec+nG1gG;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z2twbZqO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=; b=Ec+nG1gGLioqNugkOCj4hEmFRZ
	v8FguUxXZyEmTX6ETDhT4tS7Xxlg+ihdWvbNYeMA6ZszZq4Djrx8+lrH2PIw+mbtXWA1vyJBnnn4S
	3w4Q2f8zYbsEAI1h7q6Z74hTi3BC9rV4jeZ7ldDOziIbf8S/LRUkioblvqRPDkBO/IDncxBBKgclt
	pj9UY3SQQ/vNtV3kCsaU1GAwwk51r2/JxdnucYeifAHwp6L1mB8hHDjUbZVX7e9lobw/Rolznw3fi
	/2jTbarWc+EbjpC0JLqHWYY74j/NT8x0+gMmdAz7GjhYPKQ6bUl0FxbQg+YlW9xzlTGGAdRoDD89g
	16zcDniA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuI-0000000GsxV-2LRk;
	Thu, 10 Dec 2026 23:50:38 +0000
Received: from mail-pl1-x663.google.com ([2607:f8b0:4864:20::663])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuF-0000000GswX-3MAB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:50:37 +0000
Received: by mail-pl1-x663.google.com with SMTP id d9443c01a7336-2f0414c1062so409605ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946634; x=1797551434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
        b=my2Be6zbdLvNQGHeykNqcQkKkeFAbpm4qGltENuAth8QqjcpHgPgCL18A5oP3nveZW
         4cb4Mz8FZCMkaFL27JwdX4AjOOPhM4gu9aGJ7hf1aFN6akjtFOKKBv4kuL8tLHV5dTvK
         PIzr9GiVW91D44a3WLY/QXbFWAndvXIeUuel+B7d5wwC839oJG005grT6Rzpgv0OGiwU
         vwa2pDKxr4UUFYoVGFDr+U/sNbDYlDTpTilmssyEaWmxfPzd+8IG3qKZ75z3K9FZ88n/
         ZJPptbOcF27LXrgsmO5tWEELd96r1DLvgDsHENv/al3fiUk4lrJ8L1BwppleuNOMzzT3
         LUGw==
X-Forwarded-Encrypted: i=1; AL+hErGbaTwV3s34IgOF9p7ZVxl1AgS1D2v6zM8+6hgx9JYpwxp+vqVpoUE07bGKdCUGkZ1YmSrHeIHQyZSIk5jBOqzU@lists.infradead.org
X-Gm-Message-State: AB4q+uF94oFI0ZkT41YK/O/5swkGSgBB/rc6EDqUy3ksWze2c0PIJ+FB
	Rf/pcY3pdaxEPAjWD5wBU1LoL5kcXZ0jZxkKSBD+GdukzIH3gv+2xvY3TY1D6zHE9x+GVUBiLlK
	2lK+VT5x/QoKo6YgYC/UtxPSZUKdlY/ddzAkBDW8SS1cbh2X8fvtQw/N3mg8caFh4d9Q6yDQwtQ
	k8c6efLU5DLMh/NLlgNvopp7j1Z5TykdOtPtyXcpaImIfKhqPUPehjxjWvZADc6OGoyfgE0jVOa
	iQiEaZHGQLRVE6Jl9HV/qczwjV+32ceY9Q=
X-Gm-Gg: AZFdTZdWcCNthgG50oAxEnDqycZRTSKQlTIAs8V8/nwLs8/jRLqMw/RBguMQUTgdLpR
	x2g7U4RLy+qNgFdNFXts6CDg2yvRqptxvxeZtIgCn+Sfd1MjDHwjrf6OQlBo79A13Jon3m7Zm1S
	D0RTCgaCe+vzeUf9WmmdQx66BbwRokZs4plrlQGMeKfOJemRMNIpD4/X5NfqbBsA9G6YJsnyod6
	L9g+sfLX8OPrrYQ/R8PtME8cvpBkaoKjLbIvbJtWD3VN9PNiZaemBa7qyyQykKsyESFPOUd5Rs3
	ZWXKfsCdRMN6hGNKfy+2bEpOiglha5wO77IOO3tMpwgCnoX4qWjSW11Qxmq3kitjVZYeODS+EJ5
	8QShPXYv3yCPTPTRAwOXera50xZcKbVDHBwr5JnXfyaLRMHDhBLfJCSQZCDGtrMY4mg4K5wPqA3
	E7uzIraVsJXFZM6d2gK55PTVOGV6ybojSA9NEkSXdJQSI=
X-Received: by 2002:a17:90b:2e46:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b8ba85dc07mr521337a91.50.1796946634272;
        Thu, 10 Dec 2026 15:50:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bedf09b6sm125275a91.2.2026.12.10.15.50.32
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso1120151cf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946632; x=1797551432; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
        b=Z2twbZqOSclV1/CHZWVC/qwSEAuJF5ZXYhnm3CrLG1Lssr3IuzT0FcUJWwd/0acZ+v
         +9gXzDk5hZguviY5javkmobk4J2u483oOHjDnzlYRN1uMGYVXz8MpPb7WnCp8BU1b2/Y
         IOkwK4XwEej3nYSU+2kyESm3NiTjslpw2XF0g=
X-Forwarded-Encrypted: i=1; AL+hErEWesLHJL+fnVsxjJu9Y93MbGJr91ouIB+WPMwdXdRlMQnrew/x++Kr0Twsub3wXNgK2QUCoqDHguPh3giT0Blq@lists.infradead.org
X-Received: by 2002:a05:622a:4c7:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-55e991d6e3bmr22758351cf.50.1796946631888;
        Thu, 10 Dec 2026 15:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:4c7:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-55e991d6e3bmr22757971cf.50.1796946631342;
        Thu, 10 Dec 2026 15:50:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 1/5] Broadcom defconfig changes for 7.5
Date: Thu, 10 Dec 2026 15:50:16 -0800
Message-ID: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155035_843625_BA77BCE4 
X-CRM114-Status: UNSURE (   7.20  )
X-CRM114-Notice: Please train this message.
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

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/defconfig

for you to fetch changes up to a290da619053b61cd590b2d73ba6effc36b0e9b7:

  ARM: bcm2835: make RPCSEC_GSS_KRB5 modular (2026-12-01 20:58:28 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC defconfig changes for
7.5, please pull the following:

- Artem makes RPCSEC_GSS_KRB5 modular in the bcm2835 defconfig

----------------------------------------------------------------
Artem Novak (1):
      ARM: bcm2835: make RPCSEC_GSS_KRB5 modular

 arch/arm/configs/bcm2835_defconfig | 1 +
 1 file changed, 1 insertion(+)

