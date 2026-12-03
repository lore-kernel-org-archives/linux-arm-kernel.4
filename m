Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555CD606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fu20phiE;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S0zb2NDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=; b=Fu20phiENpwUT7YodP7MzvFvxd
	hSuGMDu4U8N4MgEHKRAYvQWAjVrv240ldEaRt320QKcSZGYtv/2HIqEFCkW5DVKjXmeTEYh9A5+NQ
	CkCCF0XAQqPiDNtpqDhZGL+Bbx/W9m9em7A+f/2zEr27kf4R8Xqc3NuBiYKhPiQOLloVDQcVvCvzW
	Uh90VSvMy/6XoebWTI9EbleFNQqRDQY+UJr/hJsrrUrRjr+GynfZh6NSzu2RvzrM/0IpXt6czNKIR
	EICBH8kCaudFkwlvSrWeje1yMM1cqLwojz5hWd7BjardAdU21fBieiMHRlSTXfIdyi2J0RGzq4nBu
	/Gnfpa8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEdd-0000000G1uL-3DRu;
	Thu, 03 Dec 2026 21:46:49 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEdZ-0000000G1tS-2400
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:46:47 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so188834f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796334403; x=1796939203; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=S0zb2NDhZyk02wFjVF7b/a1sUpkdBxnnyt7fqZ75n/3KhqLCUe4GowC1wTi4a+ZlG4
         BHcZ1JcPKX4Q/uKWhgY/6gqRZnv5dGL/7Hj7YyTeQ53MyDPCMJec4VF91i++iIiodckr
         nfYaozv1rf+Kj7V/QBAsAZRULe157y+x0m2W2WuqbURjbFD5eVvtapllgoMceW/a7LF9
         S/WuLeGoxpmgtHuiVQUGPKebzNIQsliOqUAFoeyQTR9NnKQVhjuJl+JKk1khIBuxVkcf
         3ZAIPLL6VTuxaWR4aUidgGngH6CshR+GzVz9K/zoAN7uLFenKu8yLYrE/ajsRcB0gK5K
         52Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334403; x=1796939203;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=pduBzD0RysAB0IPzKt0ZRcyrjHy1y5LOXQHUlEjuqcJawFSyZRWfHFExHT5SEqOxn3
         Q2XC6gGheiqlrne+mMwH4OSWJOutKhCAyfb96ErNxhIsr4bY0I8qkuSTv4Sil5gYp9CQ
         IxMsij72Lvb+5MJqm9LlSQfITpBUx7Q5wGCapdDKao7Pr5a+VxyCTO2GUcqeSn2JwsmR
         eCAqJ6HW1kMTfnHDE8ut4/ZGpM/TisozL91tdkYiKWPtk2lf8jenftBbfXlOge0kbRcq
         lJM/a2eQUL+aWztUs57RcWvNoegNK1n52bEu/GADw/bldIOnWRcGzI2/P4V6JA1j4INm
         I8JQ==
X-Forwarded-Encrypted: i=1; AL+hErEjs5bkTGxDuYgNaXajN369VXRyRFHCOcgn+akzV7GRBrcCIEAh0Oj7YGp2dmJDmMp75C/OLlWnQhdtSmzbkOq9@lists.infradead.org
X-Gm-Message-State: APuU4Z8xhn0bF1juN/K3yPDY0Dyc6Gk/J7AKz2Tw2EB+M1CQGkC24n7l
	09AS0vHg3iOGV50YEBptiB5128cgu7qLb7Q8wQlx9Xiuj1srzCZKBQcuhjQsPZPyZyg=
X-Gm-Gg: AZFdTZeY0Bey6FNL3BFbHq/KzVQjgfASgMkZ46dMEI92bW58ryE7++sBbkgulWb2Qx1
	QkEO3Q0PRmpwdXc/Gz07ojKnBARQp7xJGb6J3MbCySEdlmjePp6LCWvoGAie5uel/geaPCoaLQP
	k3X5FcslSTYrxM3q2vM9Cj9BuCLZrS7xnvQdacLHnFU+Htxon7ZqjfvGSF6aaEU6431RgvU/N2S
	+VuUBi8wBintiHp7W0k1llUCLkkbr4xHu86zttslAkeym/5jxd7onnUufuLdsVsMJSdbYtZuRDq
	MZxr+GCrIce57v9fn7cOv8PIa9lV8diq5TINeMswSVrMGcc76MqbBR3vVP/fNjoPXNawwRlfQn/
	+uMyWpFMiCyFwz8qljGi0YWj/UyQlag+lPX8jyQA9rA+YndCmFtS80PNf4iLOCq+qrC5MOSKm7q
	VLt3Ms4UEakJiuVpof1k8FA8bGqzRt7CMetQz26+MTiyjP7WsDSDnGsNSiI/Zd/R46qO99yq9v5
	jVWsijJs0uuL3lNkpG3Cr0Dig5SluED5iwDGPaMvCHV+4tgB9B5VZf/72sAo0bM0HsyBOSDKuVd
	h1lVl+hhhQQs27rd8+JPUpzZvxFOQUPnflDjAA==
X-Received: by 2002:a05:6000:2889:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4d1e9c15799mr260997f8f.38.1796334403116;
        Thu, 03 Dec 2026 13:46:43 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm1739739f8f.12.2026.12.03.13.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:46:42 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 21:46:17 +0000
Subject: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2AidCQXEW6UDNtB0wMCRVBv
 LvgO8A70aSqNAQ6UWXXpltGINMRlt+Uv8IaEQi2ty9j+4F3TcPKufy5pLilSTPHaJ1475w3Mzp
 CqfLR40nH93XddIQooGQAAAA=
X-Change-ID: 20261203-vim3l-npu-pmdomain-dd27e997791b
To: Ulf Hansson <ulfh@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_134645_553191_A5D7B3E8 
X-CRM114-Status: GOOD (  12.00  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
to control NPU SRAM power, most of the SRAM was left powered down, and
jobs on the NPU would never complete.

Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
VIM3L can now run to completion.

Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29b2ec7ef45c1d
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
index 338f70d77bf0..7560603cab4c 100644
--- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
@@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_vpu[] = {
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] = {
-	{ HHI_NANOQ_MEM_PD_REG0, 0xff },
-	{ HHI_NANOQ_MEM_PD_REG1, 0xff },
+	{ HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
+	{ HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] = {

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


