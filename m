Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCEE606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oO612bmy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmSeBuY8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=; b=oO612bmyToVJ8ycHFcvh++DTXr
	7aMpGbEx5P9KaR1J8YT5ncclGiXXYnkhkDSsmeGg6OzpYmEorBfkIxhplni3j0Ny3fgJGgQN/fy8v
	6Fn9KPU9CNbb5rfA8+wO9synPbDeTAxBFbIkBgpGQO2QJBsgh/8AWTbuNvg2u7kK3fUCfeue41cR1
	tN8OAGRCwzY9NIaRNJWzo/QcDsh8VQrCEpxEhEfPUxlZN7rRE1w1TuZ/iQLwCJbqNGkX8mTjmKUpG
	rSwwa8kaWv9n9KrHwL9LLFz9NLcUAhT3p20IR3ICirR54kJb8wGnt59taNb/dNUjTFpo/3nXwnZRR
	jUXwowng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwj-00000007Y7c-3CHJ;
	Tue, 01 Dec 2026 11:22:53 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwg-00000007Y43-3BjU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:22:52 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8461634b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124169; x=1796728969; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=qmSeBuY8kfsuRW01HLljq/PWp0bRyMn9OzRy0CUB8hIatAot/ZgkqQRXLHbxx6y6jT
         mX1CJbEqlpDr6K0oaY9JSWHS06viwDP9djLzwbT5Jh4vW7ju5cPdzLwvxysq0feIdb6j
         mrQol4McluFsNPX9d1Gbx+6LhT+JoCBKUuzAlek8OntqT/vwy4q+QRaDJ/kqUBJZkyWE
         QJGkKEgff9qKd5iFit7mNoJMQeSMsTw74qO7SXb73Kptt5SGwO5z9B+t0TMB34JTrpTu
         6rojj0penFtn/BJiOWh2Ue6tFm0J+uho6F8cDFcPLlFLRoWlG02WYFu5hPzrq51+Maq5
         PpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124169; x=1796728969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=Dj6IXS5fb5Hpj9oZZmDr/UcEwUm40Xou01W87Y5MEIsB3mU+kw9dSdp2VESpawRAqQ
         gJZdJHrTGGDRI/UcNx4N/QELs+ynLcCcjBLaU8lhy+lRqX+94R1ADkvNygV9Q/vidwk0
         +Y6URLfMaWr1x6ffT1JcFtF0k/JuXWU+As9oPp17XCewE7q12nHuOaQpChrCkaM3huN1
         50xSTeIhtpvQxvyXlYYcQ9ltyy2uShFilZp3StwnBzp3W2zpA3ytqosJoOuaBWRyFMBY
         BVbLqnhKGfCN9SR8uv3l/CtmimQhrvvT8OO6hIL5qDIBKW1JX3P2GJuy/fHZbwR7Ln5t
         khqQ==
X-Forwarded-Encrypted: i=1; AL+hErG6QX1CuomAmLDo0yswCjolK4qASuJtNyQ23K12nRWury1eSO03wwV/fkWlopayN+SZhluGrgya4Izlif+n+NoX@lists.infradead.org
X-Gm-Message-State: APuU4Z/TYl95X8HSv771LDKg9LG20cDkaTWr92GBtKrsx9tGs2c35/9m
	Ng2ZvW+pHRu78s10FkyK5qJA3xyjJVHL7ScbFhs2IWoZ3wexz2EAGaI=
X-Gm-Gg: AZFdTZe9sG+ItM5EUVmlb+HNUqQEA1BODkWaadWmrNQIZnkppdjXpKido8bUgiCXj5i
	FPyyz4RxHhqbJOqBcCEIxznYWDssI/ansySAIDRy7b9bgT8fJ0LO3ubVO4TfA/mm3ljEZh0Lcu7
	bvNZ3CnC5i4H9v+fYdOFgwMwnlwifyP791f77hubV5WHF+W9Mv8962lWCBhOsA/UMosVSkSFnGk
	qpcAG4zXPZbOagko0m1huwCGNDL0HtZLAE6sIzkFWFrNPvm9J6jDvIiEClB3AAyazKVsH98rHk7
	fkbE4pkaU61pZQxuva4JbI1V91JgcxVhHwmKU5mSiR+k71ZMDNXy61y/1L5bV9rc1TjEnPdmndg
	7X0y1DfQPcU5cLRbP78yIR8MOGDadwmDDbm8cEynaGyC8R4zjooTLZAEWlOA7zn6iQ/hcLnjIAX
	CEVNXiY+2CNnJgFavHEaVvkZv0lcp8RgXaXEtZU/ZxP2FEg8kOLjhAEvriMVQz6x72Ngscr1swy
	7ZLHAZtlDYQoprYKNxDef1sbgwU8JfNiKmYVab77ypJl+alQy9T40MmBl3vfCGrjhyzhSZCKbpW
	KhvuRNQ7n8bYwy2NBgx7kfdpK+g9ZWfwQyGcrvm7fe1wlCQ659LkgH31vxHHpKnSCEzb
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr38855169b3a.51.1796124169415;
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19739721b3a.9.2026.12.01.03.22.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: imx: Hold a device reference for main NoC QoS
Date: Tue,  1 Dec 2026 19:22:42 +0800
Message-ID: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032250_799015_2266D4D5 
X-CRM114-Status: GOOD (  13.61  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Tool use: Codex helped prepare the commit message and check the diff
against the interconnect tree.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {

