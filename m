Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C293606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wTcQPGdI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf6c+dht
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rtiPkiHyPXBIxhC6W/eEdWFIfM+pM/rrdX6nTmSX8OU=; b=wTcQPGdIcZvql7
	nz0gWf+RMDFEz36B5jLMNwaim4P0+7apcn+0XLprUp/0hmAn3GebdFst1xIZOFjeaZE/xmbMfCspS
	TEGy7hyDRBdKP8S7YZNM26Ljcz0ndCzdiBH0+7RVo/+GyUJGI7SVqcpcWhREkpvmWmnRRdPEpLOWK
	w3mjW6Vm+PZqCwC8tYchvqnQkY88x6K3dI1Jv8dMImwby+pGlQAJEYmB/BF/5BpW7KyvUuyUWPwwP
	53BYq0thaOyfxRNAMFlbvANklJ1q9WjpvCVSi/DkhDSPKNiYad/yNg83AvF1jLfcYJ7saKUpS8P86
	/qKZh4I2ZaqF9pGXwvWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac45-00000006bQX-179L;
	Mon, 07 Dec 2026 16:59:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac43-00000006bPE-1pH0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:59:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B53942E13;
	Mon,  7 Dec 2026 16:59:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6318D1F00A10;
	Mon,  7 Dec 2026 16:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662787;
	bh=rtiPkiHyPXBIxhC6W/eEdWFIfM+pM/rrdX6nTmSX8OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf6c+dhtRiAilW+moXn6XiV7l4lVyLcnqCVzdeDCG9kgPpTvdwWMn53Ga5TxVUBlN
	 Yqrtu/Y7FsXkO2dwHMvfD+cgvdvBFaQkffkLRZu89rYsoCWIREECRHHfxLIdEwakdF
	 Ly6at3C1kJx7B1sWqhP+a0sE5k5rs5aQY9GXF728aNayMNHKkb63CJtoK8VRH1fd3R
	 W0BC4OisfDJKISq7FbaQcJB/7mRvqJkg8b2OARajS0KVLSi8tlhSbpCFiV5ZCBEQ6Z
	 T7CFJbuKd+LH0oyH8GW+HqY+n6ru7TvUkW2fFDlQIBrB/fF8Dmyfiq3wvUcdZc+OWB
	 GIILP1sRiIMXg==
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
Subject: [PATCH 04/10] serial: ma35d1: Remove __init from ma35d1serial_console_setup()
Date: Mon,  7 Dec 2026 16:58:21 +0000
Message-ID: <20261207165913.619240-5-lee@kernel.org>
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

ma35d1serial_console_setup() is referenced by the non-init
ma35d1serial_console structure and can be called after init memory has
been freed (for example on deferred probe or device rebind), resulting
in a section mismatch and potential crash.

Drop the __init annotation from ma35d1serial_console_setup().

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-c90758b8-244f-47ff-b04c-05ddd653c1be
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index b6af75ebe1b5..7625c89ad727 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -588,7 +588,7 @@ static void ma35d1serial_console_write(struct console *co, const char *s, u32 co
 		uart_port_unlock_irqrestore(&up->port, flags);
 }
 
-static int __init ma35d1serial_console_setup(struct console *co, char *options)
+static int ma35d1serial_console_setup(struct console *co, char *options)
 {
 	struct device_node *np;
 	struct uart_ma35d1_port *p;
-- 
2.56.1.915.g69d5ec7298-goog


