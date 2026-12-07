Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE93606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6Aa16+W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIIi7gO/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+UTL8Pr+v3RZ+YNlO9FS4pzQIbYyoRK/eltkwJsNvdw=; b=K6Aa16+WsGyF09
	CWc5P75jaxD/Rt4tIBuzcHOQlprEhndTukKLhIhbGrF6k0iDYwHpL75sykMQ65sWuLtQvAK23uTFB
	hPwVZyH236CK4rSJyNNKGk/DeGjN19agfHnyUWO+XBj0hvOqR3bUQVpwylTjH5V5U40RdOmchwtEH
	oMaao351ASG7LmcGIAMQnLYhAALUm6ZIAZlbkpcOgi5lTGLPp5/m8oFdFUcgRMupVdOued31x1798
	BDdVUuKEe882MgFoESKWkUM8vrzL+q5XNuCw2rZlzhaQ6iO52uNgZcFyEFxdo8oG+nkrYdryZIY87
	h6ea2hjh6fC91UQXQOAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3r-00000006bJ1-0CdX;
	Mon, 07 Dec 2026 16:59:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3p-00000006bIH-29v6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:59:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4565E43794;
	Mon,  7 Dec 2026 16:59:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CECA1F00A1B;
	Mon,  7 Dec 2026 16:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662773;
	bh=+UTL8Pr+v3RZ+YNlO9FS4pzQIbYyoRK/eltkwJsNvdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIIi7gO/MIcl12PwjQjCj5GfsTUdJ3vsGbMAb8jEk2sVxx5aCmiz3dTVQPFjbrVcT
	 oPPYUM0O5NEbrpVat4y1uf+jLYrEH5w8RabV00IYTGdU4ouG5CSPkhGDshbTchFOd+
	 bNuS/PfI1L1Dcu5BxILx3U952aNQeSjZuZqjZmjEwAgbaVeunE6VieuraHdew/p2J5
	 Lq0zgg+MwdKTLIiDk13G3fZtat49NsLgySaVp3NZVeNbUCgeqq4BT3Dz0S9DmGku3u
	 8nDP6SY7ey3QSgyoeWzfYUwuHkRedrOqc3Y7loEvKdzmv2NTGolsqFjl3bAXpezE+o
	 W07HZQ+/R76vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 02/10] serial: ma35d1: Set and validate uartclk for port 0 in probe
Date: Mon,  7 Dec 2026 16:58:19 +0000
Message-ID: <20261207165913.619240-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35d1serial_probe() skips setting up->port.uartclk when
up->port.line == 0, assuming the serial console already initialised it.
When port 0 is not configured as a console (or when clk_get_rate()
returns 0), up->port.uartclk remains 0 and causes a divide-by-zero in
baud rate calculations.

Always populate up->port.uartclk from clk_get_rate(up->clk) and fail
probe cleanly if the rate is zero.

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-12897ba9-a25d-4de8-8e3b-517a610486e5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index a1c4535bb204..96c3b58d6d0e 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -734,8 +734,12 @@ static int ma35d1serial_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_put_clk;
 
-	if (up->port.line != 0)
-		up->port.uartclk = clk_get_rate(up->clk);
+	up->port.uartclk = clk_get_rate(up->clk);
+	if (!up->port.uartclk) {
+		dev_err(&pdev->dev, "failed to get core clk rate\n");
+		ret = -EINVAL;
+		goto err_clk_disable;
+	}
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-- 
2.56.1.915.g69d5ec7298-goog


