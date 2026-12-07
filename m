Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE37606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lznwnnoA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzFnF7Jx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=; b=lznwnnoAytg01HtQXSo9v1dpgJ
	VVo6sfLnveQqMWESnM+WC+N+B/HyYbwuo1EeIDS2BZeTBE6NGyCMgBAjNsdJyfGOKFMDlXGS7ZZZd
	QikgTVfGqhZCV76/aPWF7ltbetwyZh5AQhPfD5uLmHmSpKVrXmzd3lm8yCQzovNMUFiNBOSbWv02a
	6/ILidc66ErYK6Nt/1sBDOBKP2GRmeJygLm42ppIhcy/pKGA1B7KyyfBeiEVOKjPwJhdfVMPrpDJS
	Jae5rKqERxnuWWYIOVnEeYuHbAQIH7PoA1e88pHuMu3FimuvpwGAwT/tVTGCFCcXs+lylyBkMVkui
	WtqrHZ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalX-00000006EQe-1Amo;
	Mon, 07 Dec 2026 15:36:35 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalU-00000006EPQ-42W8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:36:34 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2231319a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657792; x=1797262592; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=;
        b=zzFnF7JxahNjzgM02pxI2XZeSCSbYPCCb0SknNeLOZeImNWlUCnvDImWA/Ubu5U9eb
         1PnD4nX0T1C8ot1vFv/qlro9tpvCEu7ZDDY0Rc7+K3t59Jv6WMuegOeqvIb8VQmZH4un
         sgODPjZTgQ02krtcPIJd8xwXdVXQ0YSp1gzgvyOf0d9Xjd7tFRHyNzFa7nasEEjXmJ63
         qsDiW6aAziCVjmrjl50SsBhkMjtYJMl8ZJaJbIpGpXxz22z52L/5+V3kA9S68mjYwOki
         olT8GbYejAprs5X+Wc5Q995qLTm/Jb2JNaxgimOknPX/ax8kSbRirl35JqYZvOvlEyTS
         q08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657792; x=1797262592;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2u8bIs7sD8ZkCfMjT7h5/+qSmcLcLqe5BkVuZPNZAVk=;
        b=wYi+RfDsIJPSijDli5sOqC6ByYgBP+QWYTEbA80fYeuKQeT53U/oS/vHr1/5HA0Ss3
         nbDzrLbXpu8VQ3X92+wZrnYQm92B4rKFti4G9sBpzvwxWHwtvmISasgUC7c1SG2CF4qj
         9xC/qO9K0onhvbtVPu9ijul7q20Dz+unLpjq1d6eQilT4w87BEkqgtWwknWLzUuanj2e
         NQPkfHUKi5/TNV9DFEPAbrgarXKOF8NbI9iXypQghMkllRJ3nnUMGmg8LBYdZohsq6Ip
         HuETlXJcxABSEi6PiTVY7f16sc2jN78YzBVv8VWvTzh3cYunED+fIXzHDHAV3nptS0Wk
         jZRQ==
X-Forwarded-Encrypted: i=1; AL+hErH4aK8Wa9VJ/PKQa5Fx9vl2Cz5jiQG3wsZCm29nqz+qi+VdPN0fKLOXMYa/hWjPYfzjxOhH7Hm09075NwFoHGJP@lists.infradead.org
X-Gm-Message-State: AB4q+uFvL9eE07VXa2FbQNdgR+3zUp6nY5nHCfEz10/pq8e8PJapnI56
	ZMIx45nxEcZrslt85OvE4mmf5IDRrE17quOKfMxvNyyCAkAv0SlG9S8J
X-Gm-Gg: AZFdTZfED9qgBNLsNrJKPPW1hmgOeHOcsnSBS6Hbx4zOO6O1eVfello/5mGGLn+B6+P
	Qy2hSEepaPvIOsL2Vr+g8hq91EzSGdmb3O/AIC649wygOMbhtxNGxUV8U5isSfmIDFpLtuWpJ08
	+Ihot8pxJuWqnz82bHxjJ6EqxBTO/z4iBu5LrhTFpCHlpw+GYQnDzFkOKzxz2dzHFkt8R24ueIk
	CAAFZgElxIvztpUqK9kSuh2cIsE1iQjxkU+jBoXr00zM/Hm0zU7UGBbg2HsfNTyTMPNMCCKp4iJ
	q06Hjsd/wKHIO1P1Uc0jQO8MGahNyW86iW5xr7TuenbVnGVnaFQx1H/gH4LvTlZ6ZaE3xlWRzcJ
	vn61pkNkzgXoLAMt4fvAhVRiC+fxerLsamq+6J5qXR21z1OjPYzwbMyqf+EBkZZQOJBM1lk1Sv/
	wvdpiyCjDMIuIMwWrMCIwEo+mFZv8Jem6NaWDwx6PpWfuMRnfojUef50r9oAj0T94mwwUD0NjEx
	TZ995cZwpeXLXH1vRQMMW4+48VquUDJn+mTyrLq9zT6f9EifJz5DI82nT885kj8y4pSxO6D6Fbv
	wfzr7amkYskTcRIeECuRivbjvugt1QBwWKsXl2Fl
X-Received: by 2002:a17:90b:5690:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b5e061a0dfmr6227391a91.14.1796657791989;
        Mon, 07 Dec 2026 07:36:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm18050281a91.0.2026.12.07.07.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:31 -0800 (PST)
Subject: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: Alex Guo <alexguo1023@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:36:24 +0000
Message-ID: <179665778498.1183099.8246812044237467973@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073633_008153_BEB34EC4 
X-CRM114-Status: GOOD (  15.95  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
of_get_ethdev_address() without freeing it, unlike its other error exits,
which go through the free_netdev label. In addition, mtk_probe() jumps to
err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
the net_devices of MACs added by earlier loop iterations are never freed,
and their netdevice notifiers are never unregistered. The notifier is
embedded in the freed private area.

This happens on every probe deferral, for example when the nvmem cell with
the MAC address is not ready yet, and also on an allocation failure for a
later MAC.

Make the -EPROBE_DEFER exit use the free_netdev label, and clear
eth->netdev[id] and eth->mac[id] there so that mtk_free_dev() does not
free the device a second time. In mtk_probe(), jump to err_unreg_netdev on
failure, which unregisters the notifiers of the MACs added so far and then
frees them through err_free_dev. The later cleanup steps on that path are
no-ops here because the ppe, mdio and dummy_dev are not set up yet.

Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
  603ea5e7ffa7 net: ethernet: mtk_eth_soc: fix memory leak in error path  (mtk_probe() error labels fixed for a resource not released on failure)
  8110437e5961 net: ethernet: mtk_eth_soc: fix resource leak in error path  (same driver, same class of leak)
  The free_netdev label in mtk_add_mac() and err_unreg_netdev in mtk_probe() already exist for the other failures.

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..970fa4105a9c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4867,7 +4867,7 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	err = of_get_ethdev_address(mac->of_node, eth->netdev[id]);
 	if (err == -EPROBE_DEFER)
-		return err;
+		goto free_netdev;
 
 	if (err) {
 		/* If the mac address is invalid, use random mac address */
@@ -5026,6 +5026,8 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 free_netdev:
 	free_netdev(eth->netdev[id]);
+	eth->netdev[id] = NULL;
+	eth->mac[id] = NULL;
 	return err;
 }
 
@@ -5288,7 +5290,7 @@ static int mtk_probe(struct platform_device *pdev)
 		err = mtk_add_mac(eth, mac_np);
 		if (err) {
 			of_node_put(mac_np);
-			goto err_deinit_hw;
+			goto err_unreg_netdev;
 		}
 	}
 
@@ -5391,7 +5393,6 @@ static int mtk_probe(struct platform_device *pdev)
 	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
-err_deinit_hw:
 	mtk_hw_deinit(eth);
 err_wed_exit:
 	mtk_wed_exit();
-- 
2.43.0


