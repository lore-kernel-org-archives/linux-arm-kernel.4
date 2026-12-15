Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84952606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFssBEPq;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jsElmNhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Os1LstNdD2iaBDeNfg80PoISLt98oui+4IODbwOyNoU=; b=cFssBEPqFWZ71Zi5SZJUX2zZeb
	mf2nGLdrheC0MFV9dgSjxnijQ/ZUHj0bXyN8gJU0+v0peACYE/HDNlt4o7DDyBsXWZ+1E38tcxS2N
	/fSvsdhPWXf2lm+VLoAEjVBOvg1CY2/6tPSnkM37JhjSVw8HCbFPsw1x/55DxIhJW9hPiBaSsdNgT
	NMRronTtJTzMYIyBD44rX2+/yF+0hfOrEr/0szESn3KncFoV4Qy0eN+oQg3PrzGekLeGc1GAEs9hP
	81ImAbPX//Jxi4mqVn/hsOJ8fTadB/1MNcTsRuSGv0XJdh/s2IttdfIek07ESxA4qn+q8QG7FRsle
	G0Iz38gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLHr-00000009gfm-2bKj;
	Tue, 15 Dec 2026 05:41:19 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLHn-00000009geA-11aR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:41:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Os
	1LstNdD2iaBDeNfg80PoISLt98oui+4IODbwOyNoU=; b=jsElmNhTNIaGYxCV+N
	ke1OwJTh2wh7xfNvWgPTu6xNkS6TE3udmP4Bow6t9da30z8QV8xJpo1s94W98Ep5
	78NWKPdxjU/TK7kKBTEw+GnPM/oYzt/DCCYvPDjiC30q442NRogT7ARpBtifobo9
	AlO9Hgev9d1yr+IqpF/3SqY2o=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3W5bo0iBrNw+CLw--.54874S2;
	Tue, 15 Dec 2026 13:40:56 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Frank Li <Frank.li@oss.nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-pwm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] pwm: mxs: Disable clock on invalid period divider
Date: Tue, 15 Dec 2026 13:40:55 +0800
Message-ID: <20261215054055.376-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgA3W5bo0iBrNw+CLw--.54874S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4xZrykKF45CF4DCrWUCFg_yoW8CF4DpF
	WDGrs2vayDXry0kanrWr93WF95Zw4xXFyak348Ga4Fv3WayF97trWrKw4IvFZFyrn7CF1x
	tr1SyFnrAryUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOUUUUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9AnRv2sg0umADAAA3v
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_214115_737398_259D58BD 
X-CRM114-Status: GOOD (  11.53  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi Lu <amatri@whu.edu.cn>

When a PWM channel is currently disabled (!pwm_is_enabled(pwm)),
mxs_pwm_apply() calls clk_prepare_enable(mxs->clk) so that it can query
the clock rate and program the hardware registers.

If the requested state->period is too large for the maximum divider
(PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
the divider search loop returns -EINVAL without disabling mxs->clk,
leaking a clock enable reference on every failed call.

Check !pwm_is_enabled(pwm) (which remains unchanged until the PWM core
updates pwm->state after .apply() succeeds) and call
clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
the clock running if the PWM channel was already enabled prior to the
call.

Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261213074652.408-1-cod2643377464@163.com
Changes in v2:
- Drop the redundant clk_enabled variable (Frank Li) and check
  !pwm_is_enabled(pwm) directly to match the clk_prepare_enable() guard.
 drivers/pwm/pwm-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
index e1a3df6..ece42da 100644
--- a/drivers/pwm/pwm-mxs.c
+++ b/drivers/pwm/pwm-mxs.c
@@ -78,8 +78,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (c < PERIOD_PERIOD_MAX)
 			break;
 		div++;
-		if (div >= PERIOD_CDIV_MAX)
+		if (div >= PERIOD_CDIV_MAX) {
+			if (!pwm_is_enabled(pwm))
+				clk_disable_unprepare(mxs->clk);
 			return -EINVAL;
+		}
 	}
 
 	period_cycles = c;
-- 
2.43.0


