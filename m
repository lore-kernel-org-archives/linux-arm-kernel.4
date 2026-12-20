Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D0E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S7FavMnu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZbfn0cz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=; b=S7FavMnu4NHISQ
	WeJAJGualBsKmfNKMf4y+HpjgaDOm9dQ3NEZSByaXFsadeMHT+BwpTzIL5DMvTPi1YHqsd/fbvm3d
	ZjxxGAPgZjvzHBNZTUxmFGS5DUWTzdgOSz0EKStq4kcRzR7owzT33lQHE/+7Af4QQeyrGKe/3GeHB
	BkxdOevMinDcvmcYDmWXJ4bRzIhYPMuithVpbaRedcGlibaRBuevssAwNdFkwL5RaGtrFZy3KFSBK
	U5aa87hTsD6ik819Rj8YpNKD5AoD13J2DoMeAW9PF9Yli9QB3wuhxzPF/fmLnsyhHEIRPKRY9RoLV
	U90FvcbpOyhgnjz/17EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPro-00000006raB-26zs;
	Sun, 20 Dec 2026 22:59:00 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPrj-00000006rYZ-1HVW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:58:56 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1468954a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807534; x=1798412334; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=;
        b=MZbfn0czeBvXjAWhOIhVMO/YgWz8+epKsLjGd6r4X/FhGpnhGAnkq38J0AU8hCr3s9
         JpSVHWP0YVlsqYSaldZtb2Cubk6c4/Zr8nR4AyyHOo5mMZ0btLnW6Y4AdUBEB2T2DIWo
         ggtfunh8QfN0Znp+ZzkAGpx0b2C5Ah0M6ApmevHFIL+no0fiQf/jfjzYbOyu8ntgj7P5
         U3p3BPITMzK7/3OWJ57NEUoNLvTm3TsY1VwLq242eK3f5spSrbEQA7ffRKmgmiHTzolW
         FbaFjDpn2gV5cRU4CFTpYRiMqx19CUgIrkkfJmQhoiI3+V6gIQhAkQHv0FIy0IxsxzGf
         eqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807534; x=1798412334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OL9n/DAq8zC0qRyuGHtMMpKQetgSjgQLli3zPcUj/n8=;
        b=NJ9DA+SdRYVU4oGZ2XN51aX3ybl06aPuQE8GsdIilr6CDQ7ryy6Px5Yt7s1GVzZhvE
         xA0mWrv1pCzDrwipjlIcm0Kl+X3XzVOotvvT1yV7S8ySJPvX52AJjiUH9SFYxBtz8uk4
         S4718WKwztYGic8PrsAWXS1coZHQZPxD0gljPrpZ0XR7T/W1YdvV9nWOqxEfqw5lUzvn
         n+rBU3lBBGXnlnMDXRPyqnia8+mlI6erkZl9ra1ItrWYrdftWHNjlbnz7Sm9hsubvu/B
         wt8Fjgf/n4MNDZdg9fa5ehYGHD8uKs/Q2vNE79+qjE1j1NF8CgvUr8iDV7dd+r722S+A
         bb+g==
X-Gm-Message-State: AB4q+uHI1th5cNYL25lfHG79wFN9YFRr6v52T74lO8Lg1SsXbYakDHfQ
	8jH1Je+YnNDdrNqzvnQlFPd0sjL6506f0pfBwticVsfujYME621uqoKz
X-Gm-Gg: AZFdTZdD2iC25JFGi5VKRLw2LYXq0Gcubx/unRTCxwRQjiMwLuv9e43J2Tf3FbFCJKX
	8y1wuWrqUHWITFKK3dK+/hnu3Pmb8HyHN1HZDfsSdJhTepocdhfzAaHGTllcxrOqsbHcDTwwAVY
	Z+6QKCIxxVyEgHA5gji2qs18uPTzxTqoVeG7+4UixaPAVOmrVtXooKEXCq26Mvl/DilH5lusmnz
	wCUizetygrFxZwtmi+BZISmx400CShRJ5rTsiEe2lNRIMt3rG90sQPIGGXst+mg4dsLAWnnBJjW
	G9uNZ4ieyuseJuvVabIXbv63LSHvlrN/zehwtre783FjIqyNS7FiSdYdOqbg5vtO4bkgWYez315
	fj+fr3D9IqZA7buVeCUs/gKwZJvbvZk7ZRBIQmUaWAu+n0Gl511xGq7+9f/BlIlJDH5C7zH3/XX
	Z/Q/rn0AG3KyHU4eHlGzAajqsfezUmKhRFMH67paxnu7inNGANrz9epQn4wzBwq7AUefhN5w5fX
	W6bNtTk3usox6tiXCpKKr1eHcBNa6mqWEfWYlO3G4Go7J47Vasa7BLheyVIvdjv/ZOxlc/dXsuf
	R21c8Hi3qachviNvQCIABOv9uvNOJftJ1AGnXMz1YNfbf4cwiSyXXUDmvmThxen262t/IhGaAIP
	QSV4GhzZSrBYUKX79WwkUuEihFFS+AhJE1nrwdwzvz/5918apy6A2PGi9ePscHmRE9NWTZvTWKH
	SK73qhxr6efSdzXHBhOVxBR6rAeP5byIHzDvDqifd09mA6vOXHvHEByAjn4AGC
X-Received: by 2002:a17:90b:4fcd:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b9b69002e9mr3977226a91.13.1797807534380;
        Sun, 20 Dec 2026 14:58:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/4] clk: mvebu: unregister the CPU clocks before freeing them on error
Date: Sun, 20 Dec 2026 14:58:38 -0800
Message-ID: <20261220225839.275525-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_145855_370702_033D55FB 
X-CRM114-Status: GOOD (  10.83  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When allocating a name or registering a CPU clock fails,
of_cpu_clk_setup() frees the cpuclk[] array and the names of the clocks
it has already registered, but leaves those clocks registered. The
clock framework keeps pointing to the freed clk_hw and names.

Unregister the clocks registered so far before freeing their memory.
clk_unregister() ignores the NULL entries of clocks that were never
registered.

Fixes: ab8ba01b3fe5 ("clk: mvebu: add armada-370-xp CPU specific clocks")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/clk-cpu.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/mvebu/clk-cpu.c b/drivers/clk/mvebu/clk-cpu.c
index 57e3768053d6..0565a7a419ba 100644
--- a/drivers/clk/mvebu/clk-cpu.c
+++ b/drivers/clk/mvebu/clk-cpu.c
@@ -226,9 +226,11 @@ static void __init of_cpu_clk_setup(struct device_node *node)
 
 	return;
 bail_out:
-	kfree(clks);
-	while(ncpus--)
+	while (ncpus--) {
+		clk_unregister(clks[ncpus]);
 		kfree(cpuclk[ncpus].clk_name);
+	}
+	kfree(clks);
 clks_out:
 	kfree(cpuclk);
 cpuclk_out:
-- 
2.56.1


