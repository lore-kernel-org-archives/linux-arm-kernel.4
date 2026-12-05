Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88022606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 09:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=op5YLrYX;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gq9ma67X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=; b=op5YLrYXAAlEFl28F3FcC2Se+O
	aVjCwXn8n+CxmDV6wdkii51KHpszIb28a5GZrGcmXXzqybsb/8hv3Uwww9jcFVcCDrIWd5nS16zq5
	b31N1EqFZB041xMWvT0AA8K2eFuZA9E+0QGzi12ILTfstAOF5B6W4sCYVVTUWrEbz0bJS6Gr+JBAN
	hHDJWc9T4VmlM+3TQwNvuwHzBWabgEN6aToNu5JWxR/iMDen4mA3hwjIN4G3Ic0pmRuNNGUI/2CRJ
	7EtvvIGaeD6rcpUFxG73FhsN7SkrZt9MMIsS/L4puyhen5pys11wo4jCBt12/t6UDvVgs5p7Hzh60
	AOasvwGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZm3E-00000002EWb-2mCI;
	Sat, 05 Dec 2026 09:27:28 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZm38-00000002EWD-49xb
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 09:27:26 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3b40283c001so497380a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 01:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796462842; x=1797067642; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=;
        b=Gq9ma67XX+kpVLxgbwEoxLmJ5Z9L+AKiEPF1KAEVRGUTQG6WQH7fFPo1yj0XlPlGQM
         1NsPu1YaMC89C8SQ7dtpxaOjZ/Uiizgx/+Dw03PQN6c20iMzZ9lWOFtm+aApfOCJy5DS
         0PinNMD7Ix3F3b1o2nIrevtkKlbG7B+PBouJU2SZ7dAn5UgZy2u/ce6pIYKML6jk0SYw
         xUMI8/3BGaRr399EQ2BW54TMkmBf+b8Ssoeh7BPqBoCv2sB/DfwdVlZ2fi0Kv1PWP0Ev
         acofbxCbH6GPNycgyZb+D9Qjtez0HJJAFtckWvOYOcjP71odg2stRr1Wg0PkiGMnL+iD
         SJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462842; x=1797067642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHyH5oYMApPH3iUwPqeyR/XwTZpvI2hrqvR1NGV8zig=;
        b=g9C3HQ8UCPCGK+OEjQUNUdwsUPnXg2S7XWKpGc8iVT7WYl64bR5J3x0MmE9BDRpsJC
         PicmH2h2VrzQKxzXEf9UlRrH1fS+XtusUhxL3oL4l5On9pUjx5OJDDf4xz63uSF9bMHv
         scTbQ3VH8M+HLX9sWGOlhsyaHCaoTEzLYuIU8+p0F8cY2TTQYrbOQPTBpi4GiQgdJFRr
         Szc2erkCeVhIDoNeBVzmQaN1e/ldtuw0WDzP/7DIYZL6anQkpsm3FWfMJSp5HID9+FjV
         uZkgG8kT8HRPWBJ2V6mq0xvGpbIKlUCa9iu2UCwNOCTZSmBXvt63EV4yLE2QMGTSJdID
         /2/g==
X-Forwarded-Encrypted: i=1; AL+hErEnvH5JaQgxOoy8Tudy3J1r9Tfg5GSd2PklhOoRHf/XzHwdUmrL3IfkAqpBAzqLa2uNrVXveNizxExDOLtFbuX6@lists.infradead.org
X-Gm-Message-State: AB4q+uHvtQUaTvfkbHMA8S/7rMU5u//RO06LntkUxu2aqWsW+RrfD+q+
	wvYk6bxUA3qUuPjE82Hw8zBwGBzfp+21AviC4d9UOvoIyHuLBrhzXTh9PQgN1uffe0nG1Cb7MFz
	Tk7zF+xP9QJem8A==
X-Gm-Gg: AZFdTZdbfVRzJIuKfhnGXUv9xz8y2FCPT1WIIieINvVNld9YzU6nuJv6eLsqP/oUOsj
	gN8NeFsGfoZkVSy/S+k10IMKRbneBTs6GGsEqBiTtpmrpsRL1vyfkF2I2btKHcG0euS/cvgZp8o
	/rzUjDhsOGRZ7+Af0zbhYUyt6mireSx8SDeyy/HRoOiSTomBl9PQAoj8hIQ1LHhjav68gVhjZvU
	OLjY85R7vYZbBXF6OWEcF+y+D7Sz1rbF8IdP/DquqbpU2dlYwRlkLLLDoWIWlsQL8r5CQAAdAtt
	phdkSJ2q8+lXjyOtMn7V5ovbr5s7rQ8zoZYAAJc2FcJiXPtsATfrAeUX9kWF8T1BfZhqDEZ2P+8
	LX4M/hlxrv9xAw6S0+KpmkGm8+AKDSfF6PSXkQw2F0tHlQ52T5FjGqz86vQdDHWVEvHJkQdg/Xu
	eyTgdPbcf17DruHFFCed16+uoTXpbdQPWcntma+IOZbSjwzjsceR1fX+OQJ8sCFVey0thccOdo6
	f2an1fRL80LpmzjvZkRo5sM1KHjQxT6UB1XHf+l/yKiGkNRu4YYn5E3EoewER8Oa6xIeXOJEF/6
	UEXQNh3nA5wJl2PaQdPUQ6l0VTAhGPdaWtpNX2ny+mCs03q5eHhjRyRk5cdhWBhN8ZnCuwzIRyW
	em71Ed63bUs9EE5yo7QtnsaNMEqINgu/twWLUgPq/
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr3981565a91.64.1796462841936;
        Sat, 05 Dec 2026 01:27:21 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm7991950a91.3.2026.12.05.01.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:27:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: stmmac: xgmac: fix disabling flexible PPS output
Date: Sat,  5 Dec 2026 16:27:16 +0700
Message-ID: <20261205092716.17734-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_012723_195229_D30A289A 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), disabling PPS
output 0 with PTP_PEROUT_REQUEST leaves about 15 pulses a second on the
pin instead of stopping it.

In the XGMAC register MAC_PPS_CONTROL, bit PPSEN0 selects what bits 3:0
mean. When PPSEN0 is set, they are PPSCMD0, a command to the flexible
PPS logic. When it is clear, they are PPSCTRL0, the frequency of output
0 in fixed PPS mode. The disable path in dwxgmac2_flex_pps_config()
clears PPSEN0 and then writes the stop command (0x5). The MAC reads
this as PPSCTRL0 = 5, so output 0 switches to fixed mode at that
frequency setting.

Set PPSENx when disabling, as the enable path does. Commit 520cf6002147
("net: stmmac: fix disabling flexible PPS output") made the same fix
for dwmac5 after the XGMAC code was copied from it.

Fix tested on the DE25-Nano.

Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
Signed-off-by: James Clark <jjc@jclark.com>
---
I used an LLM coding assistant to help prepare this patch.

This can be tested on the DE25-Nano using the FPGA design at
https://github.com/jclark/de25-nano-debian, which connects periodic
output channel 0 to pin 6 of JP1.

 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 6b2bfc241109..c43e8c597a09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1171,6 +1171,7 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	if (!enable) {
 		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
+		val |= XGMAC_PPSENx(index);
 		writel(val, ioaddr + XGMAC_PPS_CONTROL);
 		return 0;
 	}
-- 
2.56.1


