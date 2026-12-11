Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 21:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBtbnisc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhNZbYkb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=; b=fBtbnisc+UueFTse9RWjKciiTo
	s/scs41bBlHTCI2A1xTHzKafGptVBPNyxJ9MvWbsmACLqLiGHzmMyswT++MsNdp9fVg/jHZdc5qX1
	eNK/TsA2ufHmbHPzejJjS6H+pMOcbKoo5JWA1P88HHv4/EjHkYFdpa7tkG7uXQX4qqQ9eX6td5Ktu
	GxtM0QhGptIkSVpcP34PL/wuxOsD2ENxJkZKnwUkv8gpg/g+xr3XpX0RRTo7OQhOB+qG8EmBuIB0E
	JjPuphsR+ZUWJkd+usZs8mdq8Ip1wtvXgWR2K1oUROMQlDvqTUNagQCiGj9+uxKhloE65dfuc+AVf
	6FzzzGjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8cw-000000023NS-2F9q;
	Fri, 11 Dec 2026 21:58:06 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8ct-000000023N4-1nU5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 21:58:05 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso11502615e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026281; x=1797631081; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=;
        b=JhNZbYkbRJewIapOMRX2XWfgT57LqD9LHIf+1mYB6TfyA+4XixdJbpaXO4s79cEiOA
         OOgoVQZaA7Cr3umkVVlP6B4tus1zp90GJYYxufchJn+t2YVRPEvztjl3c+nKyhXx+amc
         4EQoYito6Aez2/GWRi7Hfs+p973kJLHMBCGXT9gbYc4RhH5rk+1euxG3ECWqiU+8VicZ
         4uDphMN8nblQ8+8CxpJHGnLrHbnmOEfmhYNmU8YcFvhTfONy2PmmxVZ2E9sI5gvSWT2c
         Sjqh89RN1cmwloF2y3bA0LLMdXscLte8Y3HLAcRPutnSmhOCjHn7ATaIk2zbLHb0RBid
         b+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026281; x=1797631081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5istc6TnZt4w7YbZD7c01zLW/7cgPi+saNRkRITD2Rs=;
        b=djSuhl1AKcqoi9nnhJ9fY/AkZGTiwhxm9BtkjZar8lUewKN70IQlw0sfq79qBWAWz+
         uJli0Zx/z6+0HrOyZ3gcJwaHUGb25ko+LILgkMw79gj7xYCyuwry1GkGwFINwh3pYm3r
         Lv0Psr8pAOXNdVogWtPafkmUZpVy1zrhqtVlUhAnxx431CLLuHQn7HC9nJRl1nZNIIvq
         fcP8zdlaKeUC5ko1hAb7WhBa3e6kNgZ+ey+q9gy3PRn0o68JbP/xQlR7yo5waG0lzmaE
         Mk9ww31b2yMmDG3l4q/stSrHtBvXT/vX7oExsWu/G7dNGuAOwuMLUcc+Z+1fH8G13EeJ
         Q7lw==
X-Forwarded-Encrypted: i=1; AL+hErFw3xIbCYjHJrDFH4WUGtBeuB8h0fDLZJMq+LtnHgq64JUG8r2+nmhGZxERrpZFB4PclYKfmJpRR1u1UefljoI1@lists.infradead.org
X-Gm-Message-State: APuU4Z9wlyIyOU7L142hePhEDDATTU2TlB9zNG39egO8VVGBACGKfLww
	loWj90rgsgmSsiAexCMSiWkgHsVcZK6RP8s29gFTNz4JWav1RA/PK32r
X-Gm-Gg: AZFdTZelD9uBlLbMLyMLf3B9mWczg4SUNLEu24yIXhtcgJ9BB2hieNBYHHpuwZRiRrc
	qA8yJS56vHWb0XLDiGP/msqiwoKfgomy5lZlSBRd7E8Kb5i3fwV4rwqSKYMX78K6zPcOtK0BuW3
	aqRXEppcvOiVLTDqruA2DiIW8pTEHNdb+3r2LVKQTx0ianYaLoLkOpqJo937rdN2lE4gFGseba1
	QZZDjlKylQrjs7kViD2KLndF1Nu2CBnyBeM9ZvDzszu/cXg/3oX+CDMGFG+oZaWi9Rq/OITSdn3
	hbrw1DGRlDFxXaD6uD65Ft2udXHn5cZXSYvzUlTgk1stTeXWZB/E9G00SX2qP7wum16RKZxHyFB
	KEpGJLu3qhcvYGYB8YY4ZSjw5pIInbmZ0VcT7BHq6e4vBQj5SXTFhvn1CgIX09vw/SLQAKp0dX1
	LYgeVBm4vDtfZBKq3xhO6A86CUwfn+iuW4YRbdC42droNFvljGRpe+KzK3+fx2fyjxExMTnF6qj
	ngzZLZn8sAKQz1dkHUFdU4HdOi7o7/UKVXMC5ceAKRNUb7pmqvRksX/e9ek2KndBLrbahnubzaQ
	q9Ir/XyseVMsMpGntakZWVhV07QDQaktgD3B7F7pcX379zfgmFZbSiM=
X-Received: by 2002:a05:600c:c173:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc27b8fcb2mr85853335e9.20.1797026280927;
        Fri, 11 Dec 2026 13:58:00 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:19ef:241b:a094:3f5e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm57393505e9.10.2026.12.11.13.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:58:00 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Marek Vasut <marex@nabladev.com>,
	Adam Ford <aford173@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	stable@vger.kernel.org,
	Advait Dhamorikar <advaitd@mechasystems.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Peng Fan <peng.fan@nxp.com>,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH v3] pmdomain: imx8m-blk-ctrl: fix suspend/resume order
Date: Fri, 11 Dec 2026 21:57:50 +0000
Message-ID: <20261211215751.510915-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_135803_534292_E093544E 
X-CRM114-Status: GOOD (  23.39  )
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

From: Vitor Soares <vitor.soares@toradex.com>

The GPC domains behind a blk-ctrl are driven with runtime PM on the
virtual devices from dev_pm_domain_attach_by_name(). Runtime PM is
disabled in the noirq phase, this is why the ->suspend callback exists:
it keeps the virtual devices runtime active, so the runtime PM calls in
imx8m_blk_ctrl_power_on() and imx8m_blk_ctrl_power_off() do not fail in
the noirq phase, while the genpd core powers the GPC domains off and on
through the virtual devices. This requires the virtual devices to resume
before the consumers of the blk-ctrl domains: genpd_resume_noirq() of a
consumer calls imx8m_blk_ctrl_power_on(), which accesses the blk-ctrl
registers expecting the bus domain to be on.

Nothing orders the virtual devices in dpm_list: they have no parent and
no device link to the blk-ctrl or its consumers. On i.MX8MM the VPU
codecs resume before the virtual devices and the CPU hangs in
genpd_resume_noirq() of 38310000.video-codec. The system never resumes
from suspend to mem; with a watchdog running, the board is eventually
reset. The same happens on i.MX8MP with the media blk-ctrl, where the
CPU hangs in genpd_resume_noirq() of the MIPI CSI-2 receiver, and with
the VPU blk-ctrl when the hantro-vpu module is loaded after the blk-ctrl
has probed.

Add a stateless device link from the blk-ctrl to each virtual device,
bus domain included, so they are suspended after and resumed before the
blk-ctrl and its consumers.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Reported-by: Advait Dhamorikar <advaitd@mechasystems.com>
Closes: https://lore.kernel.org/all/CAAPs2HTo=4+AEw1+vcU6c9vt_O2BfF+gv3FFvx9G3KLLzCOsHw@mail.gmail.com/
Closes: https://lore.kernel.org/all/fccbb040330a706a4f7b34875db1d896a0bf81c8.camel@gmail.com/
Suggested-by: Lucas Stach <l.stach@pengutronix.de>
Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/MBa8MPxL
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
Changes in v3:
- Rebase on ulfh/linux-pm next, on top of the boot-on series from Dario
- Patch 2/2 of v2 was applied for fixes; this is the remaining patch
- Collect Reviewed-by and Tested-by tags

Changes in v2:
- Link the bus domain virtual device too (Francesco)
- Add the per-domain links right after attaching, before pm_genpd_init(),
  so the error paths stay symmetric (Francesco)
- Rewrite the commit message: v1 described the ordering as a
  parent/child effect, but the virtual devices have no parent; their
  dpm_list position relative to the consumers depends on probe order
- Explain why the ->suspend callback is needed, as asked by Ulf on v1
- Add the i.MX8MP media blk-ctrl report from Advait
- Drop Lucas' Reviewed-by, the diff changed
- Update the ->suspend comment, the order now comes from the device
  links
- Rebase on ulfh/linux-pm fixes

v2: https://lore.kernel.org/all/20261126164058.2373605-5-ivitro@gmail.com/
v1: https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 31 ++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 680a76b49ac4..0b70797e758a 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -341,11 +341,21 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 					     "failed to attach power domain \"bus\"\n");
 	}
 
+	/*
+	 * Make the genpd virtual devices suppliers of the blk-ctrl so that
+	 * they are suspended after and resumed before the blk-ctrl and all
+	 * its consumers.
+	 */
+	if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) {
+		ret = dev_err_probe(dev, -EINVAL, "failed to link to \"bus\"\n");
+		goto cleanup_bus;
+	}
+
 	bc->power_nb.notifier_call = bc_data->power_notifier_fn;
 	ret = dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_nb);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power notifier\n");
-		goto cleanup_bus;
+		goto cleanup_bus_link;
 	}
 
 	if (bc_data->boot_state_readable) {
@@ -406,6 +416,15 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 		}
 
+		if (!device_link_add(dev, domain->power_dev, DL_FLAG_STATELESS)) {
+			ret = -EINVAL;
+			dev_err_probe(dev, ret,
+				      "failed to link to \"%s\"\n",
+				      data->gpc_name);
+			dev_pm_domain_detach(domain->power_dev, true);
+			goto cleanup_pds;
+		}
+
 		domain->genpd.name = data->name;
 		domain->genpd.power_on = imx8m_blk_ctrl_power_on;
 		domain->genpd.power_off = imx8m_blk_ctrl_power_off;
@@ -417,6 +436,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			dev_err_probe(dev, ret,
 				      "failed to init power domain \"%s\"\n",
 				      data->gpc_name);
+			device_link_remove(dev, domain->power_dev);
 			dev_pm_domain_detach(domain->power_dev, true);
 			goto cleanup_pds;
 		}
@@ -473,6 +493,7 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
 		imx8m_blk_ctrl_put_boot_on(&bc->domains[i]);
+		device_link_remove(dev, bc->domains[i].power_dev);
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
@@ -481,6 +502,8 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 
 cleanup_notifier:
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
+cleanup_bus_link:
+	device_link_remove(dev, bc->bus_power_dev);
 cleanup_bus:
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 
@@ -499,11 +522,13 @@ static void imx8m_blk_ctrl_remove(struct platform_device *pdev)
 
 		pm_genpd_remove(&domain->genpd);
 		imx8m_blk_ctrl_put_boot_on(domain);
+		device_link_remove(&pdev->dev, domain->power_dev);
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 
+	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 }
 
@@ -518,8 +543,8 @@ static int imx8m_blk_ctrl_suspend(struct device *dev)
 	 * can power down our domains and more importantly power them up again
 	 * after resume, without tripping over our usage of runtime PM to
 	 * control the upstream GPC domains. Things happen in the right order
-	 * in the system suspend/resume paths due to the device parent/child
-	 * hierarchy.
+	 * in the system suspend/resume paths due to the device links to the
+	 * genpd virtual devices added in probe.
 	 */
 	ret = pm_runtime_resume_and_get(bc->bus_power_dev);
 	if (ret < 0)

base-commit: 054c7e3b45d84e3f710471756775a3fe0740cd17
-- 
2.53.0


