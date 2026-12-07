Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5238606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FQiHdvmZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/86EvT8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=; b=FQiHdvmZ1+HA7hYWLShD6eXRCj
	bG3ql6tkY8muv/JwlLtx0EdJGX4QpQevY8Je+7LihxmneNJVPYH5QwUESj8rhWQQj/wk55KHv3ZX6
	TS4f8bRzWH+LDb8skuA8OpTfyvSgAuaiy1prEWXczBbyOjBKce0wW2iOCXntkMY7O2L9bHSIYGqwW
	NYEQTL3pOQkSegnqezfaVRn9Hp7tDA8wysLPnxxTsH7z7Cq7nn020y4dFrcsb3qhx70D2TRdUnm+B
	6+V8n7T4eB2njpz5UT7jqw9TqRzw4baCn5lfBA2vqOcfr0QUPsCa2595g6FxHCy+GJQnm8eEwI6px
	VUz2Khmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeUz-000000075HJ-3TWb;
	Mon, 07 Dec 2026 19:35:45 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeUy-000000075Gn-01mN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:35:45 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-71af0656bedso2091702eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672143; x=1797276943; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=;
        b=M/86EvT8bDVqFFJUfzclSFaVoIKlFGFHUaklAnx45HeKLVXkYedmgXzCS77PURM0v9
         D54n605kRMM032+PcJ4/ojGTJRlwk8wAEDwiGqNbljtrAC8C5r3yTApHAAvhmUkHhSpI
         GkrbKq4A/6WXPu5+cbdaJHxRAEqRDqzuklBNl55bf1heQjp8Q+r7WTInsvkc9rz8Bl20
         OM6kpQRyYo5Bgk9wULtR8WNDQX2a7FAdjQAhkpVheRSBll4sM54Oua8GQe1Fx2yZyUMM
         jfE0woHySmxvtSj8e4R6AihLVsdnXtV44WwU2zGDFvush21g3sgYk/SobwxGpsifi0ZL
         G3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672143; x=1797276943;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lqfQxmInWk/8FTHgme3jvXsSvY341Fvxj+RrTDoWmdk=;
        b=ZRCmdGN/wCvrLEF/l2Kw7PZe5CN2czq4SIE7eP0xVmJEBzBmmN1H9HcRIeFoSEZoAi
         1bNlAY7RLHphd7VXj1H9FMR60aYGI1o23VtIvRL1m/SVhaHJIabeUxBxgPUlPo8cPJ6g
         3RewRpDlVzTVoZIOXplqrkXK00crFLXWG0yYqh7B9MJvbZwfZOlWYQFTaZKL2QfbynK2
         nABrxYEv2RElNlZLeiAUni7QUSD25gftxIgRiXSSCUW9nOiynlbY5k8KHWuU9frjiRk3
         tHZXcX/Pq9VkgVKWX6ByQ7eJohOMBF972z3lFDVQZlldWEVTbNWVkA1FpCpQnHrQ3sMN
         hUwg==
X-Gm-Message-State: APuU4Z9D3la+ZvMG2MB9JMa/KcZhl28LwsYHAjhWFFB9L8BmuuseyAL6
	1ccPtgSnpF5tOY1q/DdJiCV+Cde9m7gJSFHN+ZQXeyej4JV4hta/zi1m
X-Gm-Gg: AZFdTZeY069dINlfg1gTJIq9z9We4p1zhS2FiZV2hr6ZZenTIvkqXexthzYmdoo+bBr
	QZQiZzbRQ3bCmJJiVciau8bPdEQshsNGj9NYCBe5y+q8Sz1l40FzB4pWRJFMXSugTlYGrLO8F3A
	Q6jNGN5b+W4XaNX4v2sR2mZPaDtBxvN8SuVZ4sdAhp2hPwFT8w3CblHwZi9S6g0IVFP+a34XjFu
	gTjXfWHM48h5sdQ2G5GXjW3Odc0S7PwF+Pq+VdehR6MSzv6qe1AeuYM3oiEmXDxTb1cY4N2/xID
	qoWv2a+RuLH2rX1FdVMSOk+ZztAe6cuCQITbdW9GoieO5kV4Abm+IOmSi/lXs6FaVA0T3XUkAT6
	n/JgQU1WuCqKv0YJjFMm2zZYiaJCX9M+vcWRXPZ9rrWgTxuONNUCWrruNkGS/hh8dKdPZrHd4FQ
	CHpaLl5R8XZcSdcrzUSOxvWwO2rW+tuxFQvI+KgDlpy63rs9bs846SgwkwSevd0TgOJVYjUGWVt
	pPQfqVVS4fpSZ8113fpcmb0sVxLw92fxH/yzHMN3w6yql5pFKejAQ/wUzsSXbg/A46IKjpmL/yU
	xNjYNG7xtdcsW4AyTuU2nhXdx0knkhtLX0buwg8aFmc1mKHNLgLL+PdftdzoKoGa1oSI63ptlBo
	oFYqAtpUsru6PsEy/YiUlVbJFvuVOTubT0DvZXKfrcn24E3mah+5knEl8gU5kalJcqtYMbag7tf
	6H6u2Cjz26f3Rhpq8vHpautFJ3/4/PbfiVXZgvzBeJP8PVUfZljU6Jjy4=
X-Received: by 2002:a05:6820:1611:b0:6f8:2346:cd8e with SMTP id 006d021491bc7-71bf20a9580mr9434484eaf.80.1796672143000;
        Mon, 07 Dec 2026 11:35:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm11858944a34.16.2026.12.07.11.35.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:35:37 -0700
Subject: [PATCH net v6] net: stmmac: preserve RX checksum capability when
 offload is disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-stmmac-rx-checksum-capability-v1-v6-1-92458d03b9c9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XSzW4CIRAH8FcxnEsDLF/TU9+j6QHYQWm7ahfca
 Izv3nHtYeNJEy7A5PcnM5xZxbFgZW+rMxtxKrXstrSxLyuWNmG7Rl562jMllJVSGl4PcSiN1zY
 MIfHxyNMG03c9DDyFfYjlp7QTnyTHbK02znsAxUjbj5jLcU76YFts7PN2SN4XpnbNuJZtSm278
 TS/Z5Jz8dPRtCg/KJtDZz1EfF8Pofy8pt0wp05q6brHXUWuMJBBA6TO23u3W7hKPO521/cCytx
 7kzsv7l29dNXjriY3OkUdyMqC6e9ds3Sf6K8h18QoA6BKEdLSvdzGOuLvgT5T+x94DBU53ZNPn
 8to4XUPoLVy6JNzfeiFDSBs9kZGnaQz1GDCLn+1MVUqoQIAAA==
X-Change-ID: 20261115-submit-stmmac-rx-checksum-capability-v1-ef6645788992
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Giuseppe CAVALLARO <peppe.cavallaro@st.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_113544_065944_548CF119 
X-CRM114-Status: GOOD (  21.33  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GMAC, GMAC4 and XGMAC rx_ipc callbacks return whether checksum offload
is enabled after programming the requested state. A zero return is
therefore expected when hw->rx_csum is zero.

stmmac_hw_setup() treats every zero return as a lack of hardware support
and clears plat->rx_coe. Disabling RX checksum offload with ethtool and
then reopening the interface loses the saved capability. Subsequent
attempts to enable offload are rejected by stmmac_fix_features(), which
uses plat->rx_coe to filter NETIF_F_RXCSUM.

Only clear the capability if offload was requested but could not be
enabled. Keep calling rx_ipc when offload is disabled so that the hardware
is still programmed with the requested state.

Found while investigating RX checksum offload behavior on H616. Maxime
Chevallier reproduced the capability loss on AgileX5, CycloneV and
STM32MP1 and verified that this change fixes it.

Fixes: d2afb5bdffde3 ("stmmac: fix the rx csum feature")
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v6:
- Restore the v2 one-line fix, following Maxime's review.
- Split live-enable failure handling into a separate net-next patch.
- Remove the Sun8i prerequisite; the fix applies to net on its own.
- Link to v5: https://patch.msgid.link/20261125-submit-stmmac-rx-checksum-capability-v1-v5-1-5bb1a9e2cb9c@gmail.com

Changes in v5:
- Base on posted Sun8i checksum-delivery v3 and retain its always-on
  checker while adding the callback's enable argument.
- Apply unrelated features in the same request when a live RX checksum
  enable fails; report the active mask to ethtool.
- Recheck a previously failed checker before RX starts. Recalculate
  features only when the checker's availability changes.
- When merging the RXALL series mentioned below, apply RXALL alongside
  VLAN stripping even if RXCSUM is refused.
- Link to v4: https://patch.msgid.link/20261122-submit-stmmac-rx-checksum-capability-v1-v4-1-b729bef2695d@gmail.com

IPC readback confirms the register state, not whether frames already in
the FIFO or ring were checked. The live NAPI and FIFO transition is
unchanged.

Changes in v4:
- Repeat feature negotiation after a reset-time RX checksum retry fails,
  so RXCSUM is masked before unrelated requested features are applied.
- Link to v3: https://patch.msgid.link/20261120-submit-stmmac-rx-checksum-capability-v1-v3-1-e9e1fd85f380@gmail.com

The sun8i checksum-delivery fix for net [0] renames the RX IPC callback.
When merging, keep its new name and body, and add the bool enable
argument from this patch. The RXALL series for net-next [1] also changes
stmmac_set_features(); apply the RXALL setting after the RX checksum
change succeeds.

[0] https://lore.kernel.org/r/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com/
[1] https://lore.kernel.org/r/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com/

Changes in v3:
- Check a live enable before reporting hardware-verified checksums;
  defer requests made while down to hardware setup.
- Keep a failed enable from blocking unrelated feature changes and
  recheck the saved request before RX starts on open and resume.
- Pass the requested state directly to the MAC and document the
  callback's return value.
- Link to v2: https://patch.msgid.link/20261117-submit-stmmac-rx-checksum-capability-v1-v2-1-059f9499c386@gmail.com

Changes in v2:
- Correct the Fixes tag to reference the mainline commit.
- Add Maxime Chevallier's Reviewed-by and Tested-by tags.
- Include the discovery and hardware confirmation context.
- Link to v1: https://patch.msgid.link/20261115-submit-stmmac-rx-checksum-capability-v1-v1-1-ea26fa3689be@gmail.com
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 39a65e9753ab..3a74f8d16b25 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3738,7 +3738,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 	stmmac_safety_feat_configuration(priv);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (priv->hw->rx_csum && !ret) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;

---
base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261115-submit-stmmac-rx-checksum-capability-v1-ef6645788992

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


