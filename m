Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A7C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kt0VEvqm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnHKZbJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=; b=kt0VEvqmRBGD6j
	WrJWgrqUkVE8uG8GPnmbn2R9pHb4L1dQw9m4oCyAvmgCWgfksIO/ygLsitTI7lFbT21loZkesq+E8
	wTNC08L7ZuGSiX+Y8U04wUFZh5sdQVtIl5ji9/GS3ksgINDK6ThEEvy8CuHog39qE2aNIpiTK4qa3
	cEyvprk54YsFnlvX40KtOM9oscNaGSpO6waD1corsWCWXFBzQcS2xrfZRNBH3OeBY+6TR7IzWhq6J
	YSUAtuqBo5WmZvoGu6fp4LYZ8mIWehQecRMIxCIfro/+dGhbk6E/hqM/KdPtKOLl2b6wMABD62bFI
	xqLC2d4SNaU/W80gwLAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfZ-0000000CYvb-22iV;
	Wed, 23 Dec 2026 06:17:49 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfL-0000000CYqf-2PDM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:17:39 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-50a3033c316so883450fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006654; x=1798611454; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=pnHKZbJsnZquOV1gSC3v6vUG6j4Mdmk4WhOf4hPnLl4qrQGDKCBPf7ael8VNW4RoK5
         N4+ilMAc+OBaXtVBQBPoaI6ro5KWjvLWGl1eZsI57cikUyG6w2OZbYl4yO3ERJs5Pkga
         n4T5xAlSGbIW/vdWUgiExFAx1j7JpNIsjScBH31rc7+CXRrvAH1uHpQnEd69l7u5RDVu
         fphJvmDZ+jXN+AsaiQbtXW+yMZn5rGOpJDXeFDTgR/vxKqXuITf0Cpt08nzoGDKoGKah
         1Q5kbfxgHpC2X2AiAtNT7LrLfQ28Qn6Ktez0I3e3zYseay27Xc+Rypbfw5rj5ZiIkYUD
         5foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006654; x=1798611454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=DCMl8ynphnLsSLBLtmxaif5fl/mQMktIy3sPNxg3GfJvGSFeYdPocKYhwWYU5u4Xeh
         aJB+YSodWfLeh5qFPglXckfmUSutFqM0dF2jIV8Fv2a5Yi0rW5FYPb90zmm0CUJfctE4
         HV2TrIW0tGuKBbB7equgcyTsGTpJbPNkif8qygc1xR0mk2gF39VYAV6Fopelh1NqQnJA
         r5EIJRiwjFSyB7rsEJ2qvg5V0HPAu2OqmZaurv2ihYgT+zScksFOKzbMvffvcq1Z03TX
         uj2UpGrQrqOugsfcsd6iLFO1W4WuQvsoVpeB/RM7W+FfBYYr0eMLnsw+oWAJLDxtB54R
         50vg==
X-Forwarded-Encrypted: i=1; AL+hErFKnFMSvZWtZfM/WESYFylQU0A0OWd8Wo2f09yZWSGKAHkARUGO8pA1w8/2Yhhv/Qw7R/TqPP/BQh5MfsOpJS15@lists.infradead.org
X-Gm-Message-State: AB4q+uEQKXcYxMlx5fZZpQlk1ZoVlwaobn43iAJjQqBwfTu/QgHRILF8
	FrrRNNZMdnkcRs76E7mmNmpitpClWWT+r5L9Cth/NMHKbgqx+zKm0lhC
X-Gm-Gg: AZFdTZeEFlDpNL7Q5KAgMkBOB0uWbp05nEUew+JiB6aVPLSULtg6mLcHtaYMzY2pvqx
	X/qiZ2r06bre6jSPafJsSDUvXQoxQ+teu7DA3Es3rIcNVmblbXqZ3Z6BfAOol2lYs8b2uGJ9KLP
	tSxMGAgrXlbgZEjpyh7UM9xZ+VLTxz94bGL1oDgHRXioNvesdpH77LsRyZHHVCXKiEETDAP7cgS
	qB9Uv6RktnOJ/C8MmvNoahUX9/xXyOGormBJKfMjbGlaMdTSp4P5B85RbvaRe0tCyJzaN2uT77b
	DugBueAFEXt3E+e89WVrblkBpFr3efqwAivjGY3CSh1atmxAeDWvTRc/97uUX7CBZslHUKtPv2e
	kP5B+0zPhTK2xufrTVQZsfg4YNSrLEuxej4wM3+PN7dYZ6CG+errMuuFOjbp5JZJw/Sxtbgwdx7
	x3rqe9mYJt1suj7X89sLelDgjZ/rME7F+DZ63UT00P1vY1GprgqU1tUFO5mpY3HMLamNZ+QypV6
	Rqv8OabQaevth/qRDYHHyegypXi35ltVNGWLjIslzXZg6Kqjcr2tGCGa9gQ6iLxDZPCRSJk+f6z
	kFDIOLUWvJ7qeQp0sREQQa6ax0AGQzAysT743YS20tK34c+E2pcaGCt3BS6HMS0MVoUwBBZR7eN
	xc1tdjGG1/Heckn0vyCoYkCRzB6J2xYNkfWJWE9bo0amH7sEn54mUA+OzLkse4Fz1B2yCg+t4v1
	EbZdFct+PwL8m8
X-Received: by 2002:a05:6871:e7c9:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-51a778113d9mr4134489fac.24.1798006654536;
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] pmdomain: imx: gpc: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:34 +0000
Message-ID: <20261223061723.2810326-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_221737_622353_A7E5089A 
X-CRM114-Status: GOOD (  14.36  )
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

imx_gpc_probe() adds a platform device for each child of the pgc node.
When a later child fails, or when the driver is unbound, the devices that
were already added stay registered. They use the regmap of the GPC
device, which devm has freed by then, for the next power transition.

Unregister them with a devm action, which runs before the regmap is
released.

Fixes: 721cabf6c660 ("soc: imx: move PGC handling to a new GPC driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index 5e70997eb135..30c52b1fc31a 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -417,6 +417,11 @@ clk_err:
 	return ret;
 }
 
+static void imx_gpc_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpc_probe(struct platform_device *pdev)
 {
 	const struct imx_gpc_dt_data *of_id_data = device_get_match_data(&pdev->dev);
@@ -512,6 +517,12 @@ static int imx_gpc_probe(struct platform_device *pdev)
 				platform_device_put(pd_pdev);
 				return ret;
 			}
+
+			ret = devm_add_action_or_reset(&pdev->dev,
+						       imx_gpc_unregister_domain,
+						       pd_pdev);
+			if (ret)
+				return ret;
 		}
 	}
 
-- 
2.56.1


