Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F8A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dmvsM6+x;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IxiP2N51
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+SfWo/q6189iCSO3gQOKgY9bvGvEy+nbl/jr1crNFg8=; b=dmvsM6+x17zXxgShVVVf7EUr3H
	n3pkBmqmSZUbI0ZSzoOsJJ004JFPsTjPMkGVj+2mxsS0slQJXyXwhRmClhS5tK5ZBgTen5PmS5Hyi
	ElwG6/SU+sgk/mGOM+mtoNe4DE8IZDzbqZtViYw3rJJ9hAnJvrIkXqtrMFRczX7hXgAv0Z2to7lUL
	35sIoQR5jodSoSNS/wZjdxYeQVWftWnaGVugLWqxhjjYWA6I3cY3m2sYoUWFtVDCoUxC4pRclrM03
	2vu3O6fiByN31i0q6DGwXdFfVZd5ufpW5rPkV9wrPCnNOL5PuCC1RRrKK0Pi+CKc8P+GBU8H4WFjX
	ZvnMkvUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM7K-000000031P3-2xTF;
	Sat, 12 Dec 2026 12:22:23 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcM7G-000000031Ni-437J
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:22:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797078112;
	bh=+SfWo/q6189iCSO3gQOKgY9bvGvEy+nbl/jr1crNFg8=;
	h=From:To:Cc:Subject:Date;
	b=IxiP2N51BSQ9c2x2JOFoR39q3zwBTwWA76E/Wxg/axWM03Hq5FSTTKy9doLvPiPps
	 ND6uqMggloMV+MaliqlhFUuJs2Hsz19a47OeMHbLoQYtBMacDYyGwLUYjBjl5Ka28y
	 SlfupGo9DffTWj1PbqhQ5Shkw/RFzt9QGqTDIuak=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 571AF2E0; Sat, 12 Dec 2026 20:21:49 +0800
X-QQ-mid: xmsmtpt1797078109ts2rzal8a
Message-ID: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+PybS1b0StvKn8WWWomkrJBTHeXVC7R2osXMRIcGdBnyRUV6ieY
	 M7U7bW2lmRsr4Itoomkhha56JvCe/DWlaq/PznTKUB3wyqo1Ho/hb/DLf7MN351GbECe+V4ZsNBN
	 ei9QCaSkRkK8Hs5u4z0/UobwgGZbtAqDfERXywDucjTDOjBIaM0p41iivZgYBUDwfC6AnFCbCTqb
	 1eLD/Xzpef21qsKOi7R6zxN/5oQjSmmRQJ2ojWOc7VX3dgFJEhYcnaWgW5LRzFe1+t/20+qw21aX
	 YC+vzYM0Su0AvCOP8cenzHHBvCoKp/mJmMPgNSQyySH7oyPc8yJLOEApwxVz5qN6ZCasSXcDnl+R
	 uvt8RjZN6tT7dt6s73qmomrfTKv07o4X3QqcYat1so16EtGDEwhRMhz6zh+AGaPOkH+4i4JqIZWK
	 JjKPBh22Jfi9OfbAhAZa7Fp+fb2qAXDsHKG6HIqKk3Qz4JSBbshTLSRHxlwDkWXBqlfZnezQLcEb
	 xnj87GUUCOCxG2yArnnXfPsuQLsn/iZaASTIpG4leiiWwrBHQQr3c5TOsqgQIzUT4NYLLrFzcPaP
	 NbxJGLIoXPG9OJa0Y0wE34oqmY+I+GMxYpUaOwPCMQFBySXwEySdzGkedSu9KPhYcVhXC2AkLA93
	 kfCT6DncX6F9QswbKJAxJQSMD9I6Qu2WcCBIZ1OYiQE1CkI1z7IBWyWDamhJpX2IR3cPTb6CUUx5
	 Z3pb/Mo0beMZGxrffNZ1eLy68j1LRMs7Z+S3jR0rlYr24zn/9bXYYZXYBXL17By34Kxv/DwCgrhf
	 rXxmvtj/I04FCRRkZcqCMOx8WKGaLpYtoyldOY1d7j/uZ1bqIyBXqsh39mHLYr+RNRKxh4ndiLNV
	 ECLshP+/dy7033AGmRskt4vyPZOR2YeOk1slGRhLBMnoOj1OcL/DqrcBco2Y7/b3aUPQ9Mq1HIR/
	 SecJl5/PYIOFxgTHep5C1Je/JhRS6606KyZRFn9qZsSHVutVtbsk8LWgt7v848ZfjH0NwLTM/xiX
	 5u/icWGWdVsbRCwT9+4qRftll6QLh70iBbDilt2BGUbQqpNFc+COPZEAfOQh4Cxau6TVoDBsRZpJ
	 XKmXKanmMW+sDLVIJnuO5ktii3lh+Ev2Qb3nL0
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Liviu Dudau <liviu.dudau@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] serial: mps2-uart: unregister the UART port on removal
Date: Sat, 12 Dec 2026 12:21:47 +0000
X-OQ-MSGID: <20261212122147.2156435-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_042219_518927_35903B9B 
X-CRM114-Status: GOOD (  11.10  )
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

The MPS2 UART driver suppresses the sysfs bind and unbind attributes,
but its platform device can still be removed. Without a remove
callback, devres frees the mps2_uart_port while the UART port remains
registered. A subsequent open of the tty can dereference the freed port.

  BUG: KASAN: slab-use-after-free in uart_port_activate+0x76/0x180
  Call Trace:
   uart_port_activate+0x76/0x180
   tty_port_open+0x152/0x280
   uart_open+0x39/0x80
   tty_open+0x26a/0xe40
   chrdev_open+0x1d9/0x500
   do_dentry_open+0x490/0xcc0

Call uart_remove_one_port() before devres releases the port and remove
the corresponding entry from ports_idr so that the port number can be
reused.

Fixes: ce87122911f8 ("serial: mps2-uart: make driver explicitly non-modular")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
platform device. Without the fix, opening the tty after device removal
triggered a KASAN slab-use-after-free in uart_port_activate(), followed
by a page fault in mps2_uart_startup().

With the fix, the tty node disappeared after device removal and open()
returned ENOENT in all three runs. Repeated device registration and
removal cycled through ttyMPS1, ttyMPS2 and ttyMPS0, confirming that
the port number could be reused.

A reproducer is available privately on request.

 drivers/tty/serial/mps2-uart.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/tty/serial/mps2-uart.c b/drivers/tty/serial/mps2-uart.c
--- a/drivers/tty/serial/mps2-uart.c
+++ b/drivers/tty/serial/mps2-uart.c
@@ -608,8 +608,17 @@
 };
 #endif
 
+static void mps2_serial_remove(struct platform_device *pdev)
+{
+	struct mps2_uart_port *mps_port = platform_get_drvdata(pdev);
+
+	uart_remove_one_port(&mps2_uart_driver, &mps_port->port);
+	idr_remove(&ports_idr, mps_port->port.line);
+}
+
 static struct platform_driver mps2_serial_driver = {
 	.probe = mps2_serial_probe,
+	.remove = mps2_serial_remove,
 
 	.driver = {
 		.name = DRIVER_NAME,


