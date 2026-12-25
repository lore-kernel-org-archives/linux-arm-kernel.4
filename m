Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE54606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 10:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PHA2g2FY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QfwM3mul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=; b=PHA2g2FYZ2UGOPAeQqMj7ah60S
	Oio8pFmxRy/PFCn/O+BZEinLXIJ/501AA9xjJJ17GeJwgJcRe5Mk6n12m6jX2ZRLPr4/qvHl0jyBe
	KOFafl4OpFAKAtyMdx088HlovsvICy2EY79gqU3UHoEZmKbi4m2IO41xTTcaDUVWqnGfIYCjWbxd7
	gMW5YulxifrleBJv+fu0j5COD36rZ/xzE1tUS9k37ZG4EE85OFsJp+yZ9WA23YbPu34J0Jl6LZ9Zx
	t/IsEeMpX3BkHRDLwAclNOZlWaXdFTX/5baJ/PTF3CGLSMprEoNPi8ExqVyaTmqueiMlgRuxnQHSx
	R0W2O3iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2Ux-0000000GDs0-0rV1;
	Fri, 25 Dec 2026 10:26:07 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2Uu-0000000GDrD-0bal
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 10:26:05 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-36a6ce64b95so939594eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 02:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194363; x=1798799163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=QfwM3mulGe1Elt4p3Vr3mOgOx0PeiXuVnEtkRmbqGpnsKVmPXuQxZq+j5yIYB2BCCs
         qEzZsUydRj9ERlf462668w5lpwlLtHjLJwvywaIwL4JPb9gJEzSTsvR0Yk6tQmRckje3
         J4sf/dStg74kd1dfFNZG4Pd6xdnpHTXI0Brdco965Xv1OrlDn5Uud9WvOJqwpi0pPRBc
         luUJd4/t1GsMXrrKLW8HntkYw52bbAn9oEIFxdQ+0+xrdP774fhmhYFNTMcbLmV/ZB8Y
         S/E8ZcF4a/cIL/SOBB6e6YddnmJyQ4NIJa4S3WGhfGVnDFnBzuM1WbzTgFL72zKY8W+K
         Kf4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194363; x=1798799163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn8sS0fukTGfUhDxZ2jq+HB0bR1urtaOV8VHPLJkbBw=;
        b=V2+6qOw69i20M+YnemHMsKyKJ3ahlh9FHzyja2Nc6oZe2a0C8RLNSHOo+kb4IQbrHu
         nIvjRSblHN415/0scHSzkr2rE0toD93LOqOp+SLenOmhhIR/4fHeyRwpPxH7xpI97U2E
         hJXW6Uuac5roxU5gkNvOrWpkyHd9wBjNaM761WxPS4l4sDEDjHebKk9fgaA2v6nZvNkb
         DxC+pWFdeZrffZEOFssjEidtqzFOvUDiv8zFqeMGlcleIm9b6ro4xGEWbDuAhApsg8Iv
         qP8NdzDYHo/suWxREi65b8iCw6QLzvHCuPwaarAIRkmzCMwZ7OqKH+39hMs8e2Yb1NXL
         w9Bw==
X-Forwarded-Encrypted: i=1; AL+hErGrn1YbBY7xfvr2MDjteqBT9Qy67cPMMPBV6y/c5J/itfXl653dksjPfYFFA2VfrilG2lelkNQHjKC6+VJclq+V@lists.infradead.org
X-Gm-Message-State: AB4q+uEiuGEWh/ASjvLjing9TEtsQHnOjlrTdoGnVkEX8y9eMxVsnSP0
	XJEdA+NzQ9KR/jwdEJgBq62PAqgtQiCfOgZNT2T/xM8CzzlquHv8n+VS
X-Gm-Gg: AZFdTZdB18D0Mu3sOkWXQ5pF8r1+gNqxhmMVGVrdVN3l0EVRhnx5cWCE1CaPIazVisg
	ZaReBXGHXLGPLx1JHmwO93BjaUIBvqQVUmaDPuX99gqO2mNHazrWul3eho3DofT8RBEaiOoDAyT
	fkvhaGLGj6fPZ1+ubyzZpxi9mVsYZr1yy2JP2bVvS3z7EDjSDHrhrEqJBfKETTS7pRG6xy3Cweu
	AgEZfVDC4xF/CzLVZPpLtXCFlsnSrNpYszgalbmWl6qac9FRxgCmkEhzdd2bmBxyBspYqOLmJjA
	0NiTNwGPlxi38txP7x6vuKn28jf0ULTgQBBsxotcNh9/j5zslnnNsvYTWm5nlAmJAX6ZPEYSlfp
	im7rxJ+E+M3ErgIhWmfeKGWUYVE7yxJJ46Nw4cCdaJ0PGISB9V65wCuiOolenOIXOg39LkZ7Ses
	I29+12Ycd9et1RwDq7JVY8Pef3ZDON8Duja5inme7uVe+aWtK5uWAXNhlzwy2jyWe17WoHjz+uG
	WSO2jilfpTADwCBifqq0ILt84cdLH6MyIqRitPui7mFkcYE8YBW64BQL+HDnYuRGckCvjpcS4pG
	ZdLVXlpPZmT5lMlVJDnND2eIEvzI5ZvWMZLVO+CH4jwU7w==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr11708330eec.22.1798194362844;
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm63051579eec.6.2026.12.25.02.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:26:02 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Wolfram Sang <wsa@kernel.org>,
	Max Schwarz <max.schwarz@online.de>,
	linux-i2c@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: rk3x: Only combine messages to the same address
Date: Fri, 25 Dec 2026 18:25:56 +0800
Message-ID: <20261225102556.1689374-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_022604_184192_BD0BB3EC 
X-CRM114-Status: GOOD (  11.93  )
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

rk3x_i2c_setup() combines a write of up to three bytes and a read
into a register read. This mode uses the address in MRXADDR for
both messages.

On RK3588, writing a register number to an RTC at 0x68 and reading
from the unused address 0x69 returned RTC data without error.

Only combine messages with matching addresses. Otherwise process
them one at a time so the read uses its own address.

Fixes: c41aa3ce938b ("i2c: rk3x: add driver for Rockchip RK3xxx SoC I2C adapter")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on RK3588 (TL3588-EVM).

 drivers/i2c/busses/i2c-rk3x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 773cbab8c85e..6eeab2aa2fb8 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -982,6 +982,7 @@ static int rk3x_i2c_setup(struct rk3x_i2c *i2c, struct i2c_msg *msgs, int num)
 	 */
 
 	if (num >= 2 && msgs[0].len < 4 &&
+	    msgs[0].addr == msgs[1].addr &&
 	    !(msgs[0].flags & I2C_M_RD) && (msgs[1].flags & I2C_M_RD)) {
 		u32 reg_addr = 0;
 		int i;
-- 
2.43.0

