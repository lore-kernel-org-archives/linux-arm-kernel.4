Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1237C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XEp561wT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6zCeTys
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=; b=XEp561wTWRJqwTMdlkSrDpXUXX
	HbDdMHAUGdnDsuJlpJuymzBOxl6Og8+dJaWlxUzHR39UJPrBb2cW4ubkD1cOkz3K4xHRwYNJXMIh1
	2oVq120kQh0qiI/7x3/of1hZORxO8uhERhywQStSZ9LJlulCkrIKABNF0pWEK8py8yaNGR0CyXJzs
	P7R2S9CpUnwxGYRBwbinAl58p7EFN4vev6xqFP3/pZhCyd2V4evycuOZitmEvYvGBxMpInbrtK1x8
	uhkm4TpVpdM3FxI3T2lS9/gAv/ZKJzAr00kSTDrjX4jPOhLCB3Es65OBwyKT9ccbVbPX7Iqh65aIp
	cO4/uBaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcprc-00000005dcZ-3wEG;
	Sun, 13 Dec 2026 20:08:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpra-00000005dcI-3IHv;
	Sun, 13 Dec 2026 20:08:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D0182601C8;
	Sun, 13 Dec 2026 20:08:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797192485;
	b=DDWjfbp7VTycY6Sbe1LZtSK9jll2t7U2NzGViy3sJb341QWTRisZrIkCPhUmrrttAuh9
	 TX3xgnyMAF9ks5dENSuhg4iz8ht/3ijLeoymVCDeenTgyYWw5mF48RAYNeh9/DzJaoTvw
	 KOpoGjKs9jS9rJIQAuuOofc+/+04tJIc8l7TFKenOsdY5jb7jMJDrgR9Cuqop97rWOhul
	 vD1b5o6HkCaS2ijEZDsbAjGHlS1eBjP1rVxmv1YQVulbpE0AZFSOpdOoXwEljNTviTuon
	 xuiySNUaAcy3PYj/reTNjpeAwgsMMVbb4oyYPHaRiSVcw/QhRoAiZX+JNJbh01wx8Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797192485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=;
	b=Wy6QCMKZmCQnCp3GxCfjOyZppc2UkiBMIVfNmGKUOTpwKFkXRoXWmBzAYe3j9kGFqcv2
	 poH6C+5yirYZPsmpGlhod4zibFyabWRRoUsnI+BL4h+r5JvXkEKM2RG9qDZuvI11TgamU
	 PGIZD1PqyEI9QIdCmBUYUNgOHgsyJJAkGUZrTS1Yz5RYVuoH0OgHQm+AGnjNW3PpUUF7a
	 nb3B0jW5UDLQjt1zelPvfYAU822nVh/ODrcaWelVuFFZq5TNu/pRaN8UengTrzFO+5CDc
	 LC7WGUbdJwlnUcpRVNrykE7nQUxYnEOQf3zP2hnDIP/f9xBxJ7ZxOPgkFjmEOjiYKDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E292C1F00936;
	Sun, 13 Dec 2026 20:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192485;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I6zCeTysjLCghyg/tcIVIYZVofeQ3OJ8/tZcoBzym78J5oQwIyWI14rxN8O0G3VcI
	 0hAwsg5XJmR83xhXQ4EMIkoE9iEehlOj/ZA/ssxIX8fWGa6zfyuqXe/C7zxlwDcLsB
	 YRSeycLOBpfCHpvQZ8EqDgtMSbTno6M52VAocYLJ/ueZHsNtOLJ11tZBTcr5EdXyZk
	 J+7T8Zbs80FgTYZz8oSG2Y0x9oSjG9YLLPeQCZ788qJplj6XumAMR6/4pcotsaQdoL
	 9UhaNReQsvSQkPdrrzZDmokmsy3DvJL2JPPJ/f3EYxukDcKGq1Vn6g6dUxMxsxeuee
	 Ylv3ad0Dezn7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68A6553674;
	Sun, 13 Dec 2026 20:08:04 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sun, 13 Dec 2026 20:08:00 +0000
Subject: [PATCH] serial: meson: Restore the port after hibernation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBtI7f8q0SJrqlmooRWBdPek5
 bd4L0IgzxSgzyJ4ujmwswkiz2DeJ7sR8pIMspC1kEKhLtFQcBavyZ94GNRtJTu1lFo0NaTs8LT
 y8y+H8X0/DVjCjGIAAAA=
X-Change-ID: 20261213-b4-meson-uart-pm-b85293d4b176
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3282; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=f3k/Sp+/7McplGhM5HUwts8YZ5e1nez6+fDbfN9ORxY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlyv5UNv/nYnkz6IJWUtbnAgvGmsuR1nn+WL4yV9UKrt
 MtWM+Z2lLIwiHExyIopskw4pHErY8nVv/4e5g9g5rAygQxh4OIUgIl0+DAy9NzfOj+5suhZX2fS
 /D1rIiI+eKpH9uZkvM3vNV3GnHJiOiPDlJJnTz7wvWapqyyqLVW6eGyffoO2pr6R1IFEwWLZ/QF
 sAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

meson_uart has no system sleep callbacks, so after resume from
hibernation the UART registers stay as the kernel that loaded the
image left them. On ODROID-HC4 that kernel does not open ttyAML0:
AML_UART_CONTROL has RX_INT_EN and TX_INT_EN cleared, and
AML_UART_MISC keeps an RX interrupt threshold of 15 bytes, which the
driver never sets. The console prints, but input, SysRq included, is
lost.

Suspend and resume the ports with uart_suspend_port() and
uart_resume_port(). With no_console_suspend the serial core resumes
the console with set_termios() and start_rx() only, so add a
start_rx() that writes AML_UART_MISC as startup() does and enables
the receiver and its interrupt.

Tested on the ODROID-HC4 console: input works after 5 of 5
hibernation cycles with no_console_suspend and 3 of 3 without it,
0 of 4 before. s2idle and deep pass, 3 of 3 each.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/tty/serial/meson_uart.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/tty/serial/meson_uart.c b/drivers/tty/serial/meson_uart.c
index 03faa39de51a..7cfe8acbbbe2 100644
--- a/drivers/tty/serial/meson_uart.c
+++ b/drivers/tty/serial/meson_uart.c
@@ -122,6 +122,19 @@ static void meson_uart_stop_rx(struct uart_port *port)
 	writel(val, port->membase + AML_UART_CONTROL);
 }
 
+static void meson_uart_start_rx(struct uart_port *port)
+{
+	u32 val;
+
+	/* A hibernation restore leaves these as the boot stages set them */
+	writel(AML_UART_RECV_IRQ(1) | AML_UART_XMIT_IRQ(port->fifosize / 2),
+	       port->membase + AML_UART_MISC);
+
+	val = readl(port->membase + AML_UART_CONTROL);
+	val |= AML_UART_RX_EN | AML_UART_RX_INT_EN;
+	writel(val, port->membase + AML_UART_CONTROL);
+}
+
 static void meson_uart_shutdown(struct uart_port *port)
 {
 	unsigned long flags;
@@ -516,6 +529,7 @@ static const struct uart_ops meson_uart_ops = {
 	.start_tx	= meson_uart_start_tx,
 	.stop_tx	= meson_uart_stop_tx,
 	.stop_rx	= meson_uart_stop_rx,
+	.start_rx	= meson_uart_start_rx,
 	.startup	= meson_uart_startup,
 	.shutdown	= meson_uart_shutdown,
 	.set_termios	= meson_uart_set_termios,
@@ -805,6 +819,23 @@ static void meson_uart_remove(struct platform_device *pdev)
 	uart_unregister_driver(uart_driver);
 }
 
+static int meson_uart_suspend(struct device *dev)
+{
+	struct uart_port *port = dev_get_drvdata(dev);
+
+	return uart_suspend_port(meson_uart_current(port->private_data), port);
+}
+
+static int meson_uart_resume(struct device *dev)
+{
+	struct uart_port *port = dev_get_drvdata(dev);
+
+	return uart_resume_port(meson_uart_current(port->private_data), port);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(meson_uart_pm_ops, meson_uart_suspend,
+				meson_uart_resume);
+
 static struct meson_uart_data meson_g12a_uart_data = {
 	.has_xtal_div2 = true,
 };
@@ -846,6 +877,7 @@ static  struct platform_driver meson_uart_platform_driver = {
 	.driver		= {
 		.name		= "meson_uart",
 		.of_match_table	= meson_uart_dt_match,
+		.pm		= pm_sleep_ptr(&meson_uart_pm_ops),
 	},
 };
 

---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
change-id: 20261213-b4-meson-uart-pm-b85293d4b176

Best regards,
-- 
Igor Velkov <iav@iav.lv>



