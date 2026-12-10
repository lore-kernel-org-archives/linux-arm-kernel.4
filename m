Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD188606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ga2S24vs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUhOqFkc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=; b=Ga2S24vsZWdbHp
	kuidp+3uYVOZ6lFolgE76h3lGwjLeACCf0dvbPwgCFp9WT09LPAy+qTaVKuguU2gRhwKtU5aGPyuK
	ssNR0R5LleMMuHVOm1uIT2YL+FpaO3o6b+uQgGK0cG44d0k+qYMHOvnVu1qYv4UoDSWNI9hNP+pwi
	Vfd2r7iKaRxC72i1KTVmBC77LVaSZO/G1Z82+Ii1YUC+9AIZUGh2p3pdXn0Usqsv18cpkkdGe16iw
	tQI6W85ZchrqiUn1OaK1yimwHgqUmyAHRN8JYISKhJCcPMhEVsOjn3Bex9142t22vbwwkwl3rgQ48
	xtbC79m27Af2IftIhijA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXLA-0000000DwXu-1SxB;
	Thu, 10 Dec 2026 06:09:16 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXL7-0000000DwXU-2qGR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:09:15 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1176093a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882953; x=1797487753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=;
        b=iUhOqFkcaxB7Ca55IvXzQx6RLEE3Qv0aFbpkraIR5FvleYFqDDjAJTk7zQRnIsBq82
         ovIW4edIDLnEXuG9+zC7cl/rMf6HRqycx3JS0tAtTW9jhXLayAIV5l4bMy18ZMoOWmDV
         Wxjh0p9U+OBtldjt+cWC9ezZZ+aaQRTqFmMMGt82Spc8Bt7Yv9sNC3F304NRDwSKOKlh
         DC9u++PGPy/xLu25U1fBAT663TOneU1gFvGkMiRM+njqPoq7a/RoR3lWWia9RNUju6SO
         hYkBFhDZCkguE7faba8hvEK0foZTMYT3n+fpsd7oJc0JBRM8uC+KBj5H52NMkYvJUBGR
         yUyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882953; x=1797487753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFeaCqmg7FMdBjrf3I7Ym7emz+tVyvLZ+RB/eDpNaDE=;
        b=BhkGpSslSatdUGQ2B/TcUMW4AKrqqX1phl/zhGtXqXm6Fah7dq+lf+EVUXcWlyYPhx
         SFZiv7EB6H828kaSMMf0Shnr4wggKk25rAHxu0NFbhOD/RxaL52TMefOPp0cpZjUgLCI
         Ul5xc2Is4hynV8adXdXGS36vTG3Tpzs46kRJLMu/R5BFPZBv8wDzuyVzGJf2fZfxmex1
         IdVuT7GwkGBnivnxRC022XVX9iGSSOPR5JnMIfDtL+PnSN2sy4RvZxAjoxij3ff+enxU
         9FJrJ7qd/+ZqXBDTj+KgC2AokYvt5JbfX+JDAAmnSCF0YQo03amnqugYdUbqlJAmGAKr
         uqEw==
X-Forwarded-Encrypted: i=1; AL+hErHRMjMxzwROSeohR4ldk1HHgFXA9/j6mOVqayS9w4oEocw2pONCNfIIUBPHaKjoxQv7G6xogAZc+8egYGUFwfEz@lists.infradead.org
X-Gm-Message-State: AB4q+uFis4H+H9OMYBny/ogQD7HE+1ZGfkTfcFoxMg1LLT+VDm0n731D
	gbgJq3+ks88VaqhD0Dw43ouwjLBhRXFH8zYzx1ORTLxNYAnZnu6NZ4sP
X-Gm-Gg: AZFdTZe8FmZzhlLP95VkEcDLiJhNJeGtrRxlKX5DwZWnF6jDzcqGZQVKYG4JU6rKdi5
	B2hjjAZETQTvxJoB9YverZZyuZ5bxUzbkI7quwFpVpFCOd+tfzii3KH1EgbSK4/n1yNw29/xkX6
	Drw9K+xHbaRX21JPqwKNwp8oy1huTaXzyg5Q1QkOZOJTFDvpzsLQwmJhz4j0XrchdnZ5PAp4yNt
	gf7jmO3Bq2+lC6Qlp45o9/eAal0hGdCt/dnK7WF0YcjdY3bLa031D5jstQNlfOy3sQc0W/8KJyX
	Cmv1QU7RDuB46eZUhqP04KH2/JOR2PGuDej0Dp0k1WBU4CGFvcGTjUWbvJWdI5dMPYVAiNQmL3Z
	gIpGp+saKFmntSlUqQ0dRC2ZZGjgcrJ1zT0u7SI/eImHaR63L0dMDx4Bc986N/NvsuWaBjR5h1s
	KEdmfo4h4lXChDL6QOEYPEdoIk2iSYP3q353gj2SgQ6jg3GouoorvSHEE5b84zkoa+/z34ul01K
	nY9xd2jUPCvJcl/OVujbi8No17zermvEZPqAWpcmHWSy+gmmebuUcJZgFN5gOcm0+3si38v2vc9
	oPccyP7/Rst+cgKBDvPWuYxAy3uARCPv4A==
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr5174053a91.57.1796882952705;
        Wed, 09 Dec 2026 22:09:12 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm3101599b3a.51.2026.12.09.22.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:12 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: boot: handle all compressed image formats on install
Date: Thu, 10 Dec 2026 14:09:08 +0800
Message-Id: <20261210060908.4190088-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
References: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_220913_740378_64DE3C87 
X-CRM114-Status: UNSURE (   7.31  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin, Will,

Gentle ping on this patch. It would be good to know if there is
anything else you would like changed.

Thanks,
Ping

