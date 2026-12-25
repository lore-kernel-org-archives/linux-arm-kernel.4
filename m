Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF44606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 12:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8h2DLsF;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=HEEzD+n5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nhH05AVKRa2sqqZQkmGo2RVXRl2gz3uUU/YrVCeQYjY=; b=p8h2DLsFH757as
	JlJp9m64edb0gPMLxSCeBufnQldk2jbW6GsAcybCYxu4nS0LWhQwuXEZLD3exu+QXUjsSLooHEIST
	J6A39jbb31DRIDpTmcQFMkScJ6bkJZy8IeA1wDlmQHCiOIYsqtlxOoO/N3NLik9QOS4GSKVnh4Zcu
	ZFqrsjW0ypTcis5KMw3VWYNCFGb90fQ5Hkn054/AXExgljwWUsNOMCQ5NjgCxJ+teOvjL8o5QedXa
	sIdPCn3MB7I3tAglwhgw8zRpa/btrCl+3zbR+YM1ChhcgzD/4e9ULsos+TE0rpXOAfczNEoNrazw8
	+awFcVM9MCkyXjwU8k3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4mI-0000000GNzd-0lhk;
	Fri, 25 Dec 2026 12:52:10 +0000
Received: from mxd-3-713.seznam.cz ([2a02:598:96:8a00::1200:713])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4mD-0000000GNxj-2afU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 12:52:06 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 0c7b0d88f28fbf220cf58390;
	Fri, 25 Dec 2026 13:51:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203115; bh=nhH05AVKRa2sqqZQkmGo2RVXRl2gz3uUU/YrVCeQYjY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=HEEzD+n5Lu5s7cfM7m3XYPsYjQsgNL3+NBvS+pQmV3vmeAlWeVvYSBje/mXnnyfEg
	 UR/P7Gm4QdOfPd9gfAyeRApNQqNoR0pJP7Xyer2kFh0meekiLKhMrtGoIKHXtC2bEQ
	 W3YL0EDqSYmPg2RB8su3FQDVIaGvstEu8SWx962rOnQFxty6/yr8ljiQaK7/ZbycII
	 kg91hEjOANzbw0KOQtaXoAMRVBxFa8UbL1/I+WxyKnqyNtcyBLFPwGcXW7FUUqDoFz
	 REWcxwcBLOdovyBR4+703KJEa5QIIlDNAVvHl5ebzw+frJQ5RfIhO+xsC/I6oAtFId
	 ZAk76B83LpWNw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id cdeceaec-0280-47e2-b451-62b78c4af23a;
	Fri, 25 Dec 2026 13:51:54 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] crypto: mxs-dcp - Do not allow unbinding the device
Date: Fri, 25 Dec 2026 13:48:34 +0100
Message-ID: <20261225124926.3025114-4-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_045205_798154_ED7BF68C 
X-CRM114-Status: GOOD (  12.41  )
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

The algorithms are registered globally and a transform holds a reference
on the module, not on the device. When the device is unbound through
sysfs, the transforms allocated earlier stay in place, but remove()
clears the global pointer to the device and devm frees its memory, so
the next request of such a transform dereferences a NULL pointer or
freed memory.

Suppress the bind attributes, so that remove() only runs when the module
is unloaded, which the module references of the transforms prevent as
long as any of them exists.

Fixes: 15b59e7c3733 ("crypto: mxs - Add Freescale MXS DCP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index d1d32a83056a..18587da454e1 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -811,6 +811,7 @@ static struct platform_driver mxs_dcp_driver = {
 	.driver	= {
 		.name		= "mxs-dcp",
 		.of_match_table	= mxs_dcp_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.43.0


