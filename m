Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62D9606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhD37usS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjkCLQhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YMxCagR6oB+ZsjmswDUnlSNBejgDm/W7/Sn73j46ouw=; b=dhD37usSrkLeXl
	+natDh7kNLVGSlq/PcON7ydCp3d2gZpxoP9uz73HQncu5/+wOdc3zywsBfpSgzWRl6M1nrJ5Qftvu
	z29A9+eCWkwvkNOSamWku4awMX0MDvIrTEfBaPFzGctz5K+khTfC0uop6u5wsNypoLtQ39Fr24C5f
	cJWSxZ/jWDR3mQ98fYzb+6MEQxADHwvKevTCpkmy8LfaHQEQp+1em7w5xKh+3XcTlcX79eNXUJCSt
	RQtaVw+aDZmJBJDS6ZGyYN5cWd+T3tH7PVFh7erhtx5Ju0ry4YhDm7u6o7Iu78/xizm6yCS2u2f7/
	QM9WPAHBBiPypHNzhGhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4F-00000006EGh-2Fst;
	Tue, 01 Dec 2026 01:54:03 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3Z-00000006Dhk-3Ypo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:29 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so101946135e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089999; x=1796694799; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YMxCagR6oB+ZsjmswDUnlSNBejgDm/W7/Sn73j46ouw=;
        b=FjkCLQhV4wZo6c67m8n2Qs3CjmV9PiDKjPLn8B5c4BsgIltPwlgiQTPL4Uf7GAIT3d
         ChJH2YLzQHGb/Z1xCgLWLw+i76TvxkFSMfMGie5yQ7wta+91qLZOx+PBzN+fWxCSd3Eb
         M6rj8BOEaHmlOJzqRQjI+cYFAoTMB6K1yo7eBPgiymoGHUbl9BG8ksuTI3kRR4RYhFu+
         rax9H7MOTao4f8gDYDldMduh/HZWPhTu3/X1sl5y73S5SwwQXOlZJ2tCrnabnrvdFl/P
         BgVEUe1Bo+BBq0TwvoSW2Jr8sLbn3O12e9b93ZPDdCH0r9+Yx10UwCicKGISb0y3dFC5
         WNIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089999; x=1796694799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMxCagR6oB+ZsjmswDUnlSNBejgDm/W7/Sn73j46ouw=;
        b=fShBn7K5L5rBJDHpE9zFP8HNBbjWF6NrOApPl17ZmTzMwsu8rAQ5RvdpxSDe80ucPI
         BPP4UyF3JZhUlVODVHYZzh0Ev7He/bY07fUhLgrxopgD1g5aRsUDj0o5/8RK7qFRFi4p
         Bsdc1S16oC+L0phZStOAl4eY0QLa8NN7TkU8gvEnGQPs+Pb/9UrkfNqaO8pH2YNhTTH1
         +weQoT/5XrAlneWCowg4o/Q3NRvDDKR0RHexwBzD3LeKs85KtsrbJRoQ1+cr4Q5BGyAg
         MEaxWhDs4rJIlM5X0M+5W1DkuFxbogrmhVRzuHBIZqAwE1UW0dPNQ9W00ncOxa+qFigz
         vOSw==
X-Gm-Message-State: APuU4Z9WhD5DlLbQ7bSxuTADHpTU/CfQsWWWU8bmurwFyym2n/meIVGq
	+biNOZ2qcCspGCZsb/U6Np0p8mO63wFVd9RsNCEfwesHIV0oVUmTm4D+rKivwws8K2eVexxZ
X-Gm-Gg: AZFdTZfEDhZc1Eefrg/EfmkYYOGfs1TwZc1HpTbwRvah7qCtZWr8ZjaNS+RZk+W6S7L
	RijVjaBuBeHQd7+uE/ykIg6iwpJ1yUenDlzP4ouIijighkR5HROl7ABUCv/Ph4XfXdLaUNXYJeE
	3ZoVbowAR+8HNPr2RqrSFMVRy5BXA0l9mWv5gXNVWl192FQRDSNI/JY9WMpfcDypNX5Qv7dc0Yi
	SAIFqL34bNJfe7As7Df9kQDMjlvMBmiphXt68REkTD0x/p87BTL2esfnlN3Lf4V8pKlGAAdBg+n
	a1iL2zhVdbuHaRAUUHojVpZDGwijie3Uw7h31QKYrJZmImEKZoS7ZVWjB+imYEHl7XtnGICvaYa
	5Qgu1DVfcAREWj/hrHZ8xzteN0JPUqS+Z1dSnVzwoN4vyrglvzB6CYav18P2uwEqIAX7svuqvmo
	oH/m85Y2AHFYbqGSnkTm0SFigd0pEHgZlD4nqIGLIHqE/Ix1EtBXz3Hromj6B2s0ZMOHEASmFUX
	kIQfmxeSMlJHHj85xAux/+dbKfspaUSC0Wx3CJS5B2wOLcg3s+bDb31JjN6wvD+qVoS4u4na1Xz
	L/9bwKd9WsYmB0wIJSOjHYjTvf/HJQQN9qnidA==
X-Received: by 2002:a05:600c:3b8a:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bb8880f0e0mr703427665e9.5.1796089999412;
        Mon, 30 Nov 2026 17:53:19 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:18 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 20/43] arm64: pi: Clear the FDT ptes on every remap in map_fdt()
Date: Tue,  1 Dec 2026 01:51:52 +0000
Message-ID: <20261201015240.1017259-21-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175321_927680_0562B551 
X-CRM114-Status: GOOD (  14.76  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

map_fdt() is called a second time once the final page size is known, and
the static ptes[] array must be zeroed before the FDT is mapped again
because the new page size gives it a different layout. The first_time
flag is initialised to true and was only cleared inside the
"if (!first_time)" block, so it was never cleared and the memset() never
ran.

Clear first_time unconditionally after the check, so that the first call
leaves the array alone and every later call zeroes it before building
the new mapping.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit cacdf8d80bbab6eaafc3bcbc5689636ac521cb0a)
---
 arch/arm64/kernel/pi/map_kernel.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kernel/pi/map_kernel.c b/arch/arm64/kernel/pi/map_kernel.c
index 357ccb562746..fa3549701927 100644
--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -219,10 +219,9 @@ static void *__init map_fdt(phys_addr_t fdt, int page_shift)
 	phys_addr_t efdt = fdt + MAX_FDT_SIZE;
 	phys_addr_t ptep = (phys_addr_t)ptes; /* We're idmapped when called */
 
-	if (!first_time) {
+	if (!first_time)
 		memset(ptes, 0, sizeof(ptes));
-		first_time = false;
-	}
+	first_time = false;
 
 	/*
 	 * Map up to MAX_FDT_SIZE bytes, but avoid overlap with

