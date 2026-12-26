Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A0D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 06:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfTsZ07y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xye0Cz/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=; b=kfTsZ07y4S888s0hq/detLcS8K
	67klDGGBtWAfLngAbVkiPk0NFl5NTF8rOkBdLM0/flTFD8cXXP6qM3EAhxRfPnt9Z0V+rXcATU970
	GPE0pHAMKWF48116BMwqs8DXeVeU8sbfB9+5+5ZiIcm/DxbJLmGv7ITSKXM/algCJ3RylnTgtGFDf
	FrcY+mYEQlw0laAqx4H1wUDF9T8E3+T3Y8u42i/QU0pURY9kWzc67+TrPnLaj5H+TUSbg+5ZfcS/S
	yGKdxAdyE5sGpvO1ejHyUGUhSa78HR4JFPrn4/DVSYdz2Zx0hkYcg+6eresklkqS63RK1WSw0APVK
	tMYt9LFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLf4-0000000H5SP-3NaA;
	Sat, 26 Dec 2026 06:53:50 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhLf2-0000000H5Rn-14Eq
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 06:53:49 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3282db206d3so5044230eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 22:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798268027; x=1798872827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=Xye0Cz/zo85JiJ1DbZFYiR1HBxR0EX7NYNRRaFtRO3f8Ng8rDhh7KiJgOJkL/eSDMB
         csa6egpc26qVEBfwol3XIIcfOhnCePY/fmHdXsvlMdoAaFS0PwCJhS0F67uLM6H8umnk
         MEq7wD5uf3I4qGLAvf8Hdcyn6QT+aYrUNaZ7swDt0/VCv0EPWDHRYH8jAMjt6YiBI638
         2y0oqSPfRA8BuEaTjLOf6H+5hNVl1V9g/bI82b1NbSTeoBlz/ljKc2jfa5dmNq9wElR7
         41L39w2V+rlZAsICT2FNdaxh23dH5zdMZ1rgPfEhxxDX73jSpkKvtkkqVw44qnqEbiPt
         aQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798268027; x=1798872827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=EPZAxhUbmkFSsBsjRUyka1ZFuMLTthVvPP1JRdANOMqTDhF5XQHXwjBpWndgJHNNYe
         w88Uo6aE0wonXEumNtb67tT4fee4eGp83jZJmwQOv80z+etBIRWVW1+MsJ0OcpxSod73
         ZD3yrtV4VmsoThdL/wi1WgMc9rZP8c6ygO5XfwGsh4tCxNNdB5JGL0n9+B3D4pXDqZb0
         lOBIl7RYr1xRcmJoxmW7JyjJHiYPsOEZGrvl8Zek/6cJRZb3+1T0K5++mAzTyOUeELYK
         qxc7aoeQ5/5Yg4t5vNljbyw13Liwbd9R6njJxJilgIqZAKZKL2/aejOtMYzkXRACVYYM
         9aJQ==
X-Forwarded-Encrypted: i=1; AL+hErFTcdE1KYdAboVPMWKl1v8KlaXsr3BVuWzhSlQ+/noAyLAEfCtso605BSee+QI+Afqdfev7z6J/milHdSiVGRH9@lists.infradead.org
X-Gm-Message-State: AB4q+uEFf4IpBA7CxNIRPEz4sb+II/TAMU/barszWi4TSHkupaG8GEVU
	ihkvtsU5/2hHjb9lYe0PH8oHytDV4D5LY21UvH/Z6ZrnBlv0utXmpqD2
X-Gm-Gg: AZFdTZd3i5nN7bl4MxzSCCnfzlu3ODGvFNWUXQswaBUnlmye3Fi1cJ1OaAOXHfDw64w
	dcoOMFNltqqUUqlCcdy8hP6cxoTh0m7iiZBH1zII68bS8TL3cKxqUZsiMKjpuWRqC1B1LER26C6
	KT5pSiezgCY7HKHD47zsAZvIlPk6OSu4Mq/j3X1OHT215hNxwS6WwzUiza+NlqMxtn/yQGt3drN
	QuACnuY5FlF1dTy2504O+xi/Lx9n3IWxhERDozk+2kefukjNyrYCRpCDzWgLh8H+nAe4AZejBnp
	t/r50D9mTijx7p/y7I7fz4Ezoz2wqoWdUSDInIlFKeVUzUw/t2HNSLtZitNKbfeO4HwAqOcBeYj
	OXARrbeaDDdORfyJa+rgR7WfzNPF82vLR3fTq2Jb6Tzct7zKY8jvlN8sv3fgbVoPAiRaDhC22Ns
	jYdSXlXM/HT+YYBXdq0olEjRhKZgzkFEDPdHOdTGryImF8R4zZzCAREiubj2wFx2Lt2aipIlHdZ
	JgXy8G2g+yF0O9Gq/HGTe4EjAMJX0sGgcsmLcGZd6Nlh2z1udNkieO6hgKIWhT5HHgkqXthH4lc
	fuHmmj7LwJdYDnxgTtZ411C1om5FOSiWNJafohX/O6D/xb5PkEwJFUiD+2HmK2L67N/XuyphnFb
	8QPuYvkb/2fQ=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr20662933eec.3.1798268026650;
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm21737773eec.27.2026.12.25.22.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	biao.huang@mediatek.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next] net: stmmac: mediatek: unwind bulk clocks on RMII clock failure
Date: Sat, 26 Dec 2026 06:53:42 +0000
Message-ID: <20261226065342.379750-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_225348_394066_75590C19 
X-CRM114-Status: UNSURE (   9.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mediatek_dwmac_clks_config() enables the bulk clocks before enabling
the optional internal RMII clock. If the latter fails, probe returns
the error directly and the runtime resume path only unwinds stmmac_clk
and pclk. The bulk clocks remain prepared and enabled in either case.

Disable and unprepare the bulk clocks before returning the RMII clock
error.

An AI coding assistant found this during code review. A local x86-64
QEMU kernel harness ran both versions of the callback with four or
five bulk clocks and a mock RMII clock registered with the common
clock framework. After injecting -EIO in RMII prepare or enable, a
successful retry and disable left each bulk clock with an enable
count of one before the fix and zero afterwards.

Build-tested the driver with W=1 on arm64. No MediaTek hardware tests
or kernel selftests were run.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4fe3075fa699 ("stmmac: dwmac-mediatek: re-arrange clock setting")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
index 859ec58730..e926a9c774 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
@@ -636,6 +636,7 @@ static int mediatek_dwmac_clks_config(void *priv, bool enabled)
 		ret = clk_prepare_enable(plat->rmii_internal_clk);
 		if (ret) {
 			dev_err(plat->dev, "failed to enable rmii internal clk, err = %d\n", ret);
+			clk_bulk_disable_unprepare(variant->num_clks, plat->clks);
 			return ret;
 		}
 	} else {
-- 
2.47.3


