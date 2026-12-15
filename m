Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67924606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 04:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZh+yzsB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkLmz9KN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=; b=oZh+yzsBOj7FJ1sL6xnLQ7RMEZ
	MgxVpUKh73aljMYAscj+t8as12ibe7A2n47bJX+BMx+y1nSYRKeEltJcfohJtvhQJy0qZwXTb7+1G
	mQ0Je3fMgeJRag62aCvDoCYs7Gm8jqbr3MxfDIj+xXwGgFYzBe2kpOCnMjYiNCynoxdtS9gPTryOW
	Er1YEE/+qpmtWu1yIRe83aqwP1Rbl/G6H+SdTp/ZF+Te5QLk6Ra5Dt8ivku1gM+/EEXOxtIbmXkKl
	abG4Vq7vgjT86tQkcdg9OsP2t6h4otv/XrGYLVd1xv1/kECXEQYSNa9IM7nuRsEHgxBnW7yUoJ8Fy
	BL1k9DjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJq9-00000009Zx5-02Fz;
	Tue, 15 Dec 2026 04:08:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJq8-00000009Zwz-0kIy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 04:08:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A33940669;
	Tue, 15 Dec 2026 04:08:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797307715;
	b=MQuRIpu2uYpCGEvNo2mWCOzr4mss8Pz2n6e7+BKEYaa+COHfoOto9s0KkWozS+5yyNqF
	 P7FfHTLgVQIQH1dHmvEWEVvDVwtzePTEwfTyovUNHRsw6Ar+JGc/nJ2sw8LKu66OzIkYi
	 XHYKc2byoLnQGGoelaJ+uSzG9R50f8m9OvlK3jcXSQjNUyJSTbiVbJzo68LyAO5C6ze5F
	 6mwcLPyBBhSb+Ctq+zGMCtdW9z4FCS+S/Di9r7u3TCBRWKHij9uCNjAzZmF1f8lMdw+nw
	 Y6FEjBaT627bTNoJ8G58SohXF4tr7ATas9EahWIFBERFwA9wSnIdeyTxFBFtgt0D38A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797307715;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=;
	b=yQamv5K9eCU4LChRGlKKInYlJrW/+pkBDL6QrxEn7mezFBJBcspCGzoxImFYl2u8NwyF
	 xFVcxX/dlDrOh0tkiEPFUV/yfqtXSvQYYQCmXyqAPNqTSNmDI5kjat41Yc0OjRcw+X4lR
	 IAE8D5FUOfjpDPju40WqV+VpOJS+vfGH0DM1C+6MDLW5ym38gtRX5XhamvguoMie4UtEO
	 gMgejpfJ2DUTwX1EVaSaGIO49vSaVleRWq5beISfUpdP8iM6hWdzKmQrzX7diSnaFMNOH
	 /BiQlx9FA1t7EyRPvo2bWmqGiPcwzzvuQWT34OVO3QS1urcgDc/SXsyo686GWXrjjdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E400B1F00936;
	Tue, 15 Dec 2026 04:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307715;
	bh=S6WLUKNuJkBz35B7QL9OHN+t5HX4eXWjZ7BLa5QMG9g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OkLmz9KNHvOwlJFC4pLClNlErJPUN503rPIZjs5oD/BHpYsBASwMhwNWXmuT+oj/A
	 MCKDKPJb/4zNeD3gYVDNIBTTeWjXMt4dCn5LVdMyYjnXmy6xphBrgymas4tCxXYcZu
	 /0vx6QJbh4zOrEeZNd5u09e71pF30ny7O+HnRmHUb+DFrJsPgmwl9FXFSRaG+I5vch
	 iCrsufh/biS1BgK7DujWa3vlbVqM+6E5/SMG0mPziTIWS5AT7+wrC/ACZOR8Nltc/5
	 5XMhAsKRLzsqqm/CwLBftzrFJum0QlN7EQ2zWrB4VqO/6pSzHRVg5pnmOU0ADLdnuy
	 /MqpbLVYiuY5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4624953F6E;
	Tue, 15 Dec 2026 04:08:34 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 14 Dec 2026 20:08:33 -0800
Subject: [PATCH] tty: serial: samsung: Use clk_is_match() in set_termios()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-samsung_tty_enable-v1-1-f361f7a27ad7@tesla.com>
X-B4-Tracking: v=1; b=H4sIAEC9IGsC/yXMQQqDMBBA0avIrBtIQjHoVUQkxlFH2lgysSji3
 Y26fIv/d2AMhAxltkPAPzHNPkG9MnCj9QMK6pJBS50rrd6C7ZcXPzQxbg16235QuMJJazqZGyM
 hhb+APa33tKof89JO6OJ1guM4AQPgBGZ2AAAA
X-Change-ID: 20261214-samsung_tty_enable-c9c0a7d06770
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797307714; l=1369;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=nS0MKt1nk4K37sUdWp30YtUCf2yR4dANDbwKyD3kZgQ=;
 b=tzy9dqwH8N2dt55NzJzM8EIu+r/PLjlPitF++jGjB3xEaKF5n6gguLbxabRg4at5IyNk9idqh
 lQSkwvYLLNaCO8KB+FVFcrNr/M9qoabTYrCa8nMQQ6Au3VOKtrRe8eZ
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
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
Reply-To: charjenkins@tesla.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charlie Jenkins <charjenkins@tesla.com>

Each call of set_termios() on this samsung serial driver ends up calling
clk_get() to populate the value of clk. clk_get() always returns a new
struct clk. ourport->baudclk will never match clk since the clk reference
is newly allocated. As a result, every set_termios() call needlessly
prepares and enables the clock again, reprograms the clock source, and then
disables and unprepares the old handle.

Use clk_is_match() to compare the underlying clocks so this is skipped when
the clock source has not changed.

Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 782d0175cfe5e..8ab30074b0e66 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1494,7 +1494,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 
 	/* check to see if we need  to change clock source */
 
-	if (ourport->baudclk != clk) {
+	if (!clk_is_match(ourport->baudclk, clk)) {
 		clk_prepare_enable(clk);
 
 		s3c24xx_serial_setsource(port, clk_sel);

---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
change-id: 20261214-samsung_tty_enable-c9c0a7d06770

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>



