Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73791606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P1ZfE27/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpWCI+aZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=; b=P1ZfE27/LKLcGTYD4imaz3jtyI
	Glono+ddayaeUc+aLx6/qNns2KOod8stLNnRwqoRUkK8IyGNbU52fcMSteKm7Yd9+zrol7RL/idpy
	PuX60rkRvU4fD6UrJK+6W4zvciLEk1zFCVGku99A9CdcFzWxWDmye/+s9SQBgUNDTxbYMxzQu2fRQ
	iyfaDXzw1kH2CHxH4VIGINYhlojUdueyQznCov/WhyEVkrPwXaWoduFvFqbdDf4fywRRE6KVLl7RY
	U0R70kAcdZZTmvjykSaz6XSIW8304Aj6k2PwjylpWwl1ClLdW0n5VkXsgLw5YiXrTIaXwA0K61mWk
	tjarxJFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdax8-0000000Bhvg-40xK;
	Tue, 15 Dec 2026 22:25:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdax6-0000000Bhv3-3nBq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:24:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E14E620A8;
	Tue, 15 Dec 2026 22:24:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797373495;
	b=vAJ9LSt/OpI2j75gmRzSNMifTxjAOaT0ztINVEzO55t59tJZkqItGRxaQYV0GW8GwGSi
	 SFYE65UKu5RXhhWgjWMoXdei2i6Mf7Pgp4SJMYOPI4dmcn7GMXMcpTDjZgZEdrpe3PGXq
	 8awb1UxTJkcoREeE3ytZt10r25PW1x96qjgDb6O7UXXwPdCDCkcgVr4+YKpctxjMXS5B/
	 pZLZgxqJuQxsHMjXAfR8EUJJc9UwziBfDpp22KFe6JWYSE7FbX00B3m30D2MLvgrkUrw4
	 p859zUo9oiLIpK/ixqPv77mMXWkOOWfpoRX28UmC68kMbves6UXuaKYKnN/1r+b7hUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797373495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=;
	b=nLMRo81Yc0i4xn05uKvTh0FE5ybEfikVhNFY7SeVtPVpSqrCtLrFK4jAjfJc6Qb4KDW7
	 aACtwV78gzrXCzuk91RPpRlfo+DBajOnXg8Zzcx8M2fIPVK38g983teYEPIq+H1bPoIVC
	 UqTyQ/uBEA2ja5aE8CMm2WM8zGMigQebLyLNacDwPL62j4i3A+FUFuRfxi3IBDGpZ4snq
	 X6Xjd8bx3TigU5a4cQnCT+TbOSPm7ANtxr1d8OM+NzP+gz6u2sUgqh7XGsOWztF/h/UAp
	 iQqKtjCUcZlrXaQcE8IqkunSqbcDKZXLdm/YLi80tz6o55d+lIlI9FTM5LTs+Nx0/Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D7201F01567;
	Tue, 15 Dec 2026 22:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373495;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GpWCI+aZLVlgJI8WIJsFvhSduH0Ohgfehj/bvAOpbmeLu7Ap+DXs72RxDMSpHAmv1
	 jaVnDiTn1o9+z5eC82fa1JD1vZ3Lg2GDROUqdhwPX0pdMxNCVTck4wChO9ShzOIcsZ
	 Ebz5wAhb4kZLdDRYNA2sUasj9T4EBPElgmSQx1Dpz7nvkPL00phIFwjA7Bls7OzfAG
	 HWP3mYzxQM88xlFEJPO9MWvhCSQbViOo5stulUNn7h8b4rCDHHsOGhtJFpDQcE+kya
	 xiCnI+uwqfF2MPk3lpolf/t3paIwXaY70k1AXjeX3rszVcYW372MeEZ0DrGsuNq2Gk
	 avf2WyKqxN8aw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B004854398;
	Tue, 15 Dec 2026 22:24:54 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 16:24:55 -0600
Subject: [PATCH net] net: thunderx: Free the RBDR page cache array on
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
X-B4-Tracking: v=1; b=H4sIADa+IWsC/yWMQQqDMBQFryJvbcAkKMSrFBfq/+rXEkuipSDe3
 ViXMzBzIHIQjqizA4G/EmX1CXSeoZ9aP7ISSgxTmEobXaql20f1ttYVikjbksg5Ry1S8Ak8yO8
 /e8HzhuaRce9m7rd7g/O8AMfBU9BzAAAA
X-Change-ID: 20261215-kbug-l3390-dd135dd999da
To: Sunil Goutham <sgoutham@marvell.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797373494; l=1466;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=6rXwpHSJtaIEUxhCLCm9dEU82z9J6Z8shnPZSPHZYWI=;
 b=FOq307CFepQLd7jsJcpqZyF7Dy2+KwjbGf5OoOqHckAFzqq/cauUpsVBu2QyJclXWqVtuXGhK
 4QpClhtgtYIA9w9V/X62apRCS9EfesO7xhrSWgC/E+1Hfc1gi40cqGQ
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: zzjas98@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

nicvf_init_rbdr() allocates rbdr->pgcache each time the queue set is
enabled, but nicvf_free_rbdr() only drops the page references held in
it and never frees the array, so it leaks on every RBDR teardown. Free
it in nicvf_free_rbdr().

Found by a static analysis tool.

Fixes: 5836b4429777 ("net: thunderx: Support for page recycling")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/cavium/thunder/nicvf_queues.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/cavium/thunder/nicvf_queues.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
index 3ffa672ca29f..8ebfe0395c38 100644
--- a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
+++ b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
@@ -369,6 +369,7 @@ static void nicvf_free_rbdr(struct nicvf *nic, struct rbdr *rbdr)
 		}
 		head++;
 	}
+	kfree(rbdr->pgcache);
 
 	/* Free RBDR ring */
 	nicvf_free_q_desc_mem(nic, &rbdr->dmem);

---
base-commit: a6beb9999c18f98613e49465ff52132969d5f5e1
change-id: 20261215-kbug-l3390-dd135dd999da

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>



