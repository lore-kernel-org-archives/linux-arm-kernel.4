Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 05:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTdcZMF6;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=AnM6p6DA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kFZZ74mZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7NUj0v/VbshGYzOv14xXqpyOppqVwEbgStX/5te5VKA=; b=yTdcZMF6ulmWObIxyEv446A1ji
	0MRpMOFPMeAhif181z0qOVoeC2KmXniWwequqtvm/85HEpWx2bBK2hgpZiiKdiNTT3Q/5AjLi/neV
	2pzImBHYjXBHU1lZwAGG1/E1t/XLIyA6xRTcBMkOpQW1dLka3UkLXMaDFgtQ6NvmavDuIKzPCSRbk
	ZTk1qCBMj5HzJx8fwZINm4Urnwu2e1ptdMO3HsCJFDsJQr97Le0DX48H/YdsxfX5EIJ8z3Eim8TpX
	nIcFVmID31NS2O6o9nefuhz/ZIdwEXTIxQ/Bxxu8kT/6uUdpuGDfTxqklns06ussIPMlqsUKgiaGl
	bsxOhm1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFgT-00000002Xyh-0vmv;
	Sat, 12 Dec 2026 05:30:13 +0000
Received: from flow-b5-smtp.messagingengine.com ([202.12.124.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFgQ-00000002Xxs-1gSX
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 05:30:11 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id D70191300EB6
	for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 00:30:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sat, 12 Dec 2026 00:30:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797053407; x=1797057007; bh=7N
	Uj0v/VbshGYzOv14xXqpyOppqVwEbgStX/5te5VKA=; b=AnM6p6DAxP7GeycAgu
	SrbRhfX0hIco1Bi251FAmaeqmIIvCwQDq/uRpUa7UcueGN8jaiwgnZUgzF+7TQ6V
	f1zleEhfqxOFk6WBn/V9Pu7cyzuU+kXqJLAj23BjpnAVK3DjB7xOu8Dl14lqIfn4
	D8jJIOgPvcE2yZs6MiCQ0ek86vEzFwWKHnM8yZLa8RwtKK9ghCTeTvQt56/Cp73Q
	8m672jU16tbNtN2qbh7y5XUJLOik7Loqf+hdiTgJoLaWiIDcuMV0ft5IL/0mi5TF
	BJkzo2McEk60/vEWjyean0Y/Y+HhjIZnwtDb5HgdVGFmKHTlNgZkhNI8DO1IYgeT
	iw6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797053407; x=1797057007; bh=7NUj0v/VbshGYzOv14xXqpyOppqV
	wEbgStX/5te5VKA=; b=kFZZ74mZp/5fIu8LnvSB/zuWxNrcSf16e5vodF9XfDq7
	flW9QOFEvKCXKVpgNQ0fbGut5ZZQTELCNgv9/hh5BhQsDeii6A9zSjrN6Aqvcu9R
	x6Vg++u6BD6PxPi3Z0/OG6xWqWhOCzqUlCXQkPgtyxhr+N8fv4r1bGP2vny+Rb8G
	anjmOR7B5wCyvobRIPwRQFXgL5oPl+qPWsLNZgWhtCMHCwq+umF1wquxty7xeXfl
	jZ0Yxyt/PwfBNeNy+lOPq1YUWRMUmqTXlhrrOOZ6luyh2LmGvZoob6yf4K0PHUu/
	IrjSrjExA286rpqbB7HjDb8V1mL882+aA6aM8fvozA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797053407; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:K498t1itL2njdFz6QrP/fxu623jibffaLWfT8as9PYcXhZK
	/wKydHCRZpEUkQaMkqmdZ9dN5JKSgQ86YDLdJFrgvUJ4d/GrAw9u2FsrU8bT318R
	XpLlJMAzQ8/svs3eVdO2+EcX/TkPTrQ3Q9NnDwTR5bniweyE3zt2K7Mo16rlH2xf
	ZOy3VdEr2sE4R08KFXrX3qOQdcfRatQ0n+8cqYriOr9PtwucQ6onfTkKfH/i3q3/
	6SDY8/k+z+QjbkFslsp8ssOZoqb/xZefRy4JKQtDnZvIxSh0gJ6M7MGOOr1phQoq
	ULVb+uOOhbx68OJdHvx2vlrfXVqvdXI2VrOsfrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:0VIeG7S6CeJ/l3b82zX/rw4LXanA3Hur4SKXeLatb8w=:tPGm6iZpc5DmBL01c6ed9Dh5AWr6lM8FP5MZlAPiKOs=;
X-ME-Sender: <xms:3tsca966eYhUVziP7GVdlXXr7jrOW_B-xITdYQMpdLhaLrHGj5nMCg>
    <xme:3tsca2tvkf9S5cY4K1UcD_NbgVtHZr0DLYKidaTRYTCsVIfjV3vOPdYV30DVXyLmt
    FLpWIoJY0ndqSadhwe2u_I8nL0Cue65qYlmfFc4ZrF_gwBXj7uxi9E>
X-ME-Received: <xmr:3tsca_3L-8P5QCC3PY8BYDsuOdB1vO-_mT9XqdbtbTgL8MHqsCLpZxSYmsnZzanWTK3WKKtablheIm2NzcPxkJb4IWmft9fSMA>
X-ME-Proxy-Cause: dmFkZTFFyAMAvZU1wO09ti52+WLyHxji3pczD4/ZE3NZvVX9T9/C04OOXPNockw8DdmL/l
    pRM4HgQ/1DV38x6vcvpnu0ebCx8j6KqJP/g6DLqLCpAaVxHzJVXBJguW6wJ5NRF6zIddFn
    /r8ReG5x4jcWIhB4rY2na7+ZzqgvM6Zt/5pNBdhdMm9Y542dGm5eGnQ1t6fMI5l+PSX5l6
    621uXXqo4tlcKNwSYV1WQxCTiI5yzSadUWUz+4O9fTUfB1glPU3d7/qId8lpEvAMAVZ2fx
    hMciAVvG6e4aotuScWsvmPfJnpMluy8n1Grs7h6xYgdhlx+KV/HGawJaNdqVhytE1PBgSt
    VoZoP/SiILzlH7ab0tsqGi+zNXtNUJ9JNSBY+yZkmw88wabzmP7fayLYPoSFPpG/7nFjv3
    aSAKghktLNwFz75WHvcJLaL1MBBrUW4udHBN2ojY3H+ikPBZNQ+/aAHC4/siu63SJW1Z5y
    rxt6Q7jXbAARWIXrgeMoy2vCBKu6CoCsdYF2NJmr6x7NhJxEDaf41o7zqF9pdYh1qqDWb5
    kjYjk1W2nZIGaLgHYNyedisclGdH2YdAkDSayce5Grau8IuRzEdz8MrrqPHo3QisebtWRB
    diU987Qr+KvkLfcxjl4xZArb+JGBrMOAxQ6v3X7iqDiv82E0igZToEfqrEUQ
X-ME-Proxy: <xmx:3tsca_plZVGD3mXbk-iWi8-kY-b1qBapy--lSIQOfietavr1guNhMA>
    <xmx:3tsca_KdzdYqDtKPOhoVhlIU5bjWI7QnM803LLL0-2Y9yybod0PQZw>
    <xmx:3tsca7R9itMbuCilvEQTa82_2H1lZ8ywBg3CllR7Ar6OHj356u41rg>
    <xmx:3tsca3NLcELDCHL9tI9fsjwWeQgpy1UO4RdtsxclmSylV845hlq4xA>
    <xmx:39sca1epLUdNtM7rzMAaHy7Cpy6wl2EUG-3vSEmkKqyBHfMQeTPxcS-X>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 00:30:03 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 12 Dec 2026 06:29:47 +0100
Subject: [PATCH RFC] mmc: dw_mmc: skip the IDMAC OWN wait on the Exynos7870
 SDIO host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-mmc-sdio-own-v1-1-d6fbb7e27b64@lvkasz.us>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mj3dzcZN3ilMx83fzyPF3DFCNzY9NEo+REUwsloJaCotS0zAqwcdF
 KQW7OSrEQweLSpKzU5BKQQUq1tQAQ/GjcdQAAAA==
X-Change-ID: 20261212-mmc-sdio-own-1d2735a2ca58
To: Jaehoon Chung <jh80.chung@samsung.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797053403; l=5747;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=tPGm6iZpc5DmBL01c6ed9Dh5AWr6lM8FP5MZlAPiKOs=;
 b=pOSte5LpIKBeQQhzkj7A7rz7BnyxjL+37+FCFiz7ywi3q6DyxV8Zdf6c9jXQfjfzpoKSz43oq
 /XKbhogJ/WiAZ4+4W0qMc8R5t0ssZeqLT7qnjnJ1joQ/9oMbqlH5JTB
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_213010_540803_5588CB0C 
X-CRM114-Status: GOOD (  23.32  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_mci_prepare_desc() waits up to 100 ms for the OWN bit of a
descriptor to be cleared before it reuses it. The wait was added by
commit 3b2a067b98b4 ("mmc: dw_mmc: avoid race condition of cpu and
IDMAC") against a late OWN clearing write from the IDMAC hitting a
freshly configured descriptor.

On the Exynos7870 SDIO host (the one the Wi-Fi chip sits on) the IDMAC
does not clear OWN in many of the descriptors it has completed. Counting
the descriptors that still have OWN set at the start of each request
shows that 99% of the requests find at least one (23891 of 24064 in one
run), and resetting the IDMAC does not clear them. They stay set until
a request rewrites that descriptor, so the wait runs into its 100 ms
timeout, the request fails with -EINVAL and falls back to PIO. With
brcmfmac this keeps brcmf_wq at 99% CPU and limits Wi-Fi to about
2 Mbit/s. The eMMC host on the same SoC appears to clear OWN in time,
the reason for the difference between the two hosts is not known. The
vendor kernel never checks OWN, so it does not notice.

Add DW_MMC_QUIRK_IDMAC_STALE_OWN for the Exynos7870 controllers and
skip the wait on a host that has the quirk and MMC_CAP_SDIO_IRQ, which
only picks the SDIO controller here. Other hosts, such as the eMMC one,
are unchanged.

Tested on a Samsung Galaxy A6 2018 (SM-A600FN) running v7.4-rc6: iperf3
over Wi-Fi goes from about 2 to 120 Mbit/s upload. With 4 parallel
streams for 60 s in each direction there are no errors in the kernel
log, and a 256 MiB random file copied in both directions has the same
SHA-256 at every end.

The root cause analysis, the instrumentation behind the numbers above,
the code and this commit message were prepared with the help of an LLM
(Claude, claude-sonnet-5-5). I reviewed the result and tested it on the
hardware described above.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
Sending this as an RFC: I am new to the dw_mmc IDMAC code and the root
cause is not understood. The analysis and the patch were prepared with
the help of an LLM, as described in the commit message. I reviewed the
result and tested it on hardware.

Two questions:

- Is skipping the wait acceptable here, given the race described in
  3b2a067b98b4? In testing (60 s, 4 streams, both directions, SHA-256
  check of a 256 MiB file) no problems showed up.
- Is a per host quirk selected by MMC_CAP_SDIO_IRQ the right way to pick
  the SDIO host, or would a separate controller type or a DT property be
  preferred?
---
 drivers/mmc/host/dw_mmc-exynos.c |  2 ++
 drivers/mmc/host/dw_mmc.c        | 18 +++++++++++++++++-
 drivers/mmc/host/dw_mmc.h        |  2 ++
 3 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/dw_mmc-exynos.c b/drivers/mmc/host/dw_mmc-exynos.c
index 4b76b997ddc1..e72a7cef72ce 100644
--- a/drivers/mmc/host/dw_mmc-exynos.c
+++ b/drivers/mmc/host/dw_mmc-exynos.c
@@ -141,6 +141,8 @@ static int dw_mci_exynos_priv_init(struct dw_mci *host)
 		priv->ctrl_type == DW_MCI_TYPE_EXYNOS7870_SMU) {
 		/* Quirk needed for certain Exynos SoCs */
 		host->quirks |= DW_MMC_QUIRK_FIFO64_32;
+		/* IDMAC leaves OWN set in completed descriptors, see dw_mmc.c */
+		host->quirks |= DW_MMC_QUIRK_IDMAC_STALE_OWN;
 		host->dma_threshold = 512;
 	}
 
diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index e0d3508b915e..2953cc019acc 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -696,6 +696,19 @@ static int dw_mci_idmac_init(struct dw_mci *host)
 	return 0;
 }
 
+/*
+ * The IDMAC of the Exynos7870 SDIO host leaves OWN set in descriptors it
+ * has already completed, so the wait for OWN to clear in
+ * dw_mci_prepare_desc() often runs into its timeout. Hosts with
+ * DW_MMC_QUIRK_IDMAC_STALE_OWN that are also SDIO capable (which only
+ * selects the SDIO controller here) skip that wait.
+ */
+static bool dw_mci_idmac_unreliable_own(struct dw_mci *host)
+{
+	return (host->quirks & DW_MMC_QUIRK_IDMAC_STALE_OWN) &&
+	       (host->mmc->caps & MMC_CAP_SDIO_IRQ);
+}
+
 static inline int dw_mci_prepare_desc(struct dw_mci *host, struct mmc_data *data,
 				      unsigned int sg_len, bool is_64bit)
 {
@@ -703,6 +716,7 @@ static inline int dw_mci_prepare_desc(struct dw_mci *host, struct mmc_data *data
 	struct idmac_desc *desc_first, *desc_last, *desc;
 	struct idmac_desc_64addr *desc64_first, *desc64_last, *desc64;
 	u32 val, des0;
+	bool unreliable_own = dw_mci_idmac_unreliable_own(host);
 	int i, err;
 
 	if (is_64bit)
@@ -727,7 +741,9 @@ static inline int dw_mci_prepare_desc(struct dw_mci *host, struct mmc_data *data
 			 * isn't still owned by IDMAC as IDMAC's write
 			 * ops and CPU's read ops are asynchronous.
 			 */
-			if (is_64bit)
+			if (unreliable_own)
+				err = 0;
+			else if (is_64bit)
 				err = readl_poll_timeout_atomic(&desc64->des0, val,
 					IDMAC_OWN_CLR64(val), 10, 100 * USEC_PER_MSEC);
 			else
diff --git a/drivers/mmc/host/dw_mmc.h b/drivers/mmc/host/dw_mmc.h
index 5c2a8d0e9fb4..22e7be7af472 100644
--- a/drivers/mmc/host/dw_mmc.h
+++ b/drivers/mmc/host/dw_mmc.h
@@ -275,6 +275,8 @@ struct dw_mci_dma_ops {
 #define DW_MMC_QUIRK_EXTENDED_TMOUT            BIT(0)
 /* Force 32-bit access to the FIFO */
 #define DW_MMC_QUIRK_FIFO64_32                 BIT(1)
+/* IDMAC does not clear OWN in completed descriptors, do not wait for it */
+#define DW_MMC_QUIRK_IDMAC_STALE_OWN           BIT(2)
 
 #define DW_MMC_240A		0x240a
 #define DW_MMC_280A		0x280a

---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
change-id: 20261212-mmc-sdio-own-1d2735a2ca58

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>


