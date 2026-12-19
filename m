Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31714606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 02:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C3iuqbSv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf5cllC8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=; b=C3iuqbSvLh0yLl
	MrpPnt50jsOunZ8aWNREMdU008kKSDIT87JNUUMzvYhKV0hXDm6EfmplqeEXpGTeSMwiFYuvmup7g
	Mc6mdmrLNcUAMcp5h/3Sj9FFKABe3KenulTL6LQk/ESFANk1MY8iG+6wo/sqtkcyFoQEbH2Hj3uDd
	VvD2lAw2QSjkTNnvqd8uw/3H1MFskBdrqwfKkA+F5tQMzstT50nozCOyFjRJdzxaPhMNq7JaaVCRy
	1UNGZxXpMJV3sv0SHgZ9mrS+O/Kke5sYnlqHOQEqWP0eh69zKQ/xauyRrGrrSmnWAiw6UtE4RPHUt
	hwUZj090GRA2TGPUGw1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xekQf-00000003xz9-0Yi7;
	Sat, 19 Dec 2026 02:44:13 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xekQN-00000003xwB-02zK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 02:43:57 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1400915a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648234; x=1798253034; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=Uf5cllC8vyOG1I9U3VdUFThjA1RoCbqUnP6tkpXe1l4RFA5T+hPZsWvRMMToEa9pff
         CR79HbViWq7bV2dqLsunWFZxzKA5vo7IUMbZZQPCwiWAt1flGXiZ99y5A5q9e/AFrwww
         PIhEuZEz0PWqo4Zh8/mwMn08huL/8blLS1t7eZt9MahuL7DsAsR1sp9Laq+DMuiqXJhj
         SQPQ/cCRi4D3SuwUEXX2g6Q++ZIt1EdWKqqBC8UO4KPNDCW/3PhkH/uoJ0S03WGh7NG4
         gW3jl6EYgdID4uaAXBZpI5VGVL5q+rRfs5GmIlfVvFUnHm2BTMXDEF/qEG/dWD5cB+S9
         E7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648234; x=1798253034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X+Su7ZRoOlOiZa+xL5ryHSvbrBLNl7ZzRqsh86J2atI=;
        b=nDGPd2ob7xF7FF1mWogaeDvnfs+a13xgkW0ZJqMYY5ikO1ZzxOXsC/KstYEE31rhbv
         Y9PpSjED2Dn0U++tVScOhec52DPRAZ7cyMLCdv1AxlnpWutpeUdPhtNDHa10J3O1BY3y
         2k1s6kHYtSkK10s65evuBbdO5NFcQ7OLfP3cOBL5y4fYW+YM8tE2PHjoW418VxOrGVpi
         FJnbbC3j7Ey3SXM57no1ncmXDlxONkgTi+PGDSBhKDEqZyojbmJVh0UIuFaHbhjofHa5
         BA36BmXDJ/noO+9qVkz5tgAABiSvFv1rUd1/lFrlur0l6tNRkjmpstSTH/1Z2r9k2wl7
         rm5A==
X-Forwarded-Encrypted: i=1; AL+hErExGS1k6JNkBV8WHyn3uK6SPv/uoLdUqi/GQ37hyWRmC+y6oF3ZoRPnQxJav1kT6I4c06eFs2B4EAlhEySPpszq@lists.infradead.org
X-Gm-Message-State: AB4q+uEnP3zeyCaWCo5EJ6th2JTuggMVYoAWa4Js/t4SiNI0sFS0Xz7n
	IVwMYOQarF+PyNBi8lCy+LPqmOgpLSk4mVOOVMyJyOsId5Hz5KA5CuDX
X-Gm-Gg: AZFdTZdTy27XPb8M7wCsXTRQqri6bz2SYFQABd2F8qMxY3XJE3cdH8FE6Ogeoz8uQ9d
	uWlX7ap8bYtfhP9Eq+Uc+mVP5qbErXhDOhOD+wS54OeILnE9E1px1Z01Ucmk0B2kLHJ4PBHaorK
	0ALXYoI/XDjPZGItAjDmAfTSaWMNhV/ACY5mWIQt6EQw+DLnNObNAOksSMz04e2ue4+p0FHZn2G
	LR0W3qQgVupzIItKizJGRmOZo3Rfkq5mKPfMjcePK4M93CxyFSGZm9uXxO/ufkpAgUeKmLt6G8U
	NiBzf2tFpxGTxTLovi8ytN1WC1FY8cO49ebWmmZyyeXadQVDXnLh6nmEqNUmCGpLSYAQt9xYM7r
	2unn8YfkYZVPbBd3FrErFAPqGjhNZaEg0ZAR+n089TLrQunPmKhQZvaY1HbfX/BcdG5wxpEbQrj
	k9Q1RmaIDdBqYscaoB0lA0wiPvsJGnw8C+Iu7yRLo+vREl8Dit4TJBCpV0WLA8+7eO068LO0AVt
	TfU6EMbdtjv6VS4lq1UBDHi/FEUpsSaY/TxP2Bqa4/iTcs0Sxxq6rECJNfm0q3d9h5ObecIPXYm
	WYB8TMT0KlLcbeQJup9XodFLBzQUBF0qC4rOGvYaVS+V8YQ6S+6CYlBq06LchPziJVT2OH7YTi/
	+swmsMo2hNltOcw==
X-Received: by 2002:a17:90b:3c88:b0:3b9:4abb:b3de with SMTP id 98e67ed59e1d1-3b9b696208amr277263a91.42.1797648234030;
        Fri, 18 Dec 2026 18:43:54 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:53 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] media: bcm2835-unicam: Clear dummy_buf_cpu_addr after dma_free_coherent()
Date: Sat, 19 Dec 2026 10:43:40 +0800
Message-ID: <20261219024340.2243100-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024340.2243100-1-0xbeac@gmail.com>
References: <20261219024340.2243100-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_184355_742769_C366BCD1 
X-CRM114-Status: GOOD (  15.72  )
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

On the err_dma_free path in unicam_register_node(), dma_free_coherent()
frees node->dummy_buf_cpu_addr without clearing it to NULL. When
unicam_unregister_nodes() subsequently runs during unwind or
unicam_remove(), it sees a non-NULL dummy_buf_cpu_addr and calls
dma_free_coherent() a second time on the same buffer:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Cc: Dawei Feng <dawei.feng@seu.edu.cn>
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split out into a separate patch, drop the redundant change summary, and
  move the note about the earlier unmerged patch below ---, per Dave
  Stevenson's review.
- Note: an earlier unmerged patch addressing this same dummy_buf_cpu_addr
  double-free was posted at
  https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
  (Dawei Feng is CC'd).
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index 6cb284b..2832fce 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ err_dma_free:
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
-- 
2.53.0


