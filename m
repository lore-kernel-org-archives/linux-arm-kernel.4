Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A85606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UxzcV4LD;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C0/TUuG8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=; b=UxzcV4LDlc7krADd6cZQ4RBeJZ
	iCbWL/F3KwDk61WOHDNgVrgcV7tXyqGbVhd65knsulGJLlEhSH4QcwBZsxmD60Y4OmGnS/CvxsYv4
	TXNfPem8/PtKxtZxlbLoctkNtm6LeZPzpqQpHvYfAc74uvZE0RAv6nOPQdeij14ASKDyVQvcx7IkU
	3iqNiPTTpdF8JK2AbJQveM1f4IH5X+e6GU5xuWZyhk6Xu1HKrYG0YPk18PKR41lvvNP5WDra14Rwz
	2MJkxuilZNRzuqGbdf8oTvCuZMlGYXwGXmtUov8fmdJDT6LHTeXfCTzc/j0olllnCIytbrHK64vPm
	UOIDlEqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXTq-000000016jI-0Kku;
	Fri, 04 Dec 2026 17:53:58 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXR9-000000016NI-26DE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:52:45 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso14053235e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406669; x=1797011469; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=;
        b=C0/TUuG85Jmu7tK1MbX85AGSqHquatqbKCbvq1h7xha5KnIzDskgS0yuh0zM/n4b/Q
         VsLQkD0CyrNSDrLToC0yarS7SY2xPB15EtOno9+0TBVyfleQBmiANFnJofe6ihV6tjZb
         NHd6lHdLAqZrQ6d6pFZobmgFRbERiH5Rn8d9lcfc1YKmFhZgv5a5ttEqXFFPCI9eFlO/
         /13DwKr6lP25XIJkcOWv8sz51J0hWZ/5AfVjVSdRUHitzbMLPQ74uW+DK08YUSA6TJm0
         3apQy+FoooP3+NRb6eD+JstOcNRBwbE5qFbwV1ZiujMZJZ+vf3hvlcz6Mp3Q4ZvAWllE
         DziA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406669; x=1797011469;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ul1zyYswS5QqOG3Sx6wxnNUxzWH7hHHwR0FZZ1sMJs=;
        b=ZAdDz71G7coAi4DcDFEDd80uE/b3OyXloKBBOQ9BHEJEPotaZGjn4RLDP8WHEmrkYY
         QkOKd4UN7h0uokskrY7huezD6UXQOF7ijgVVBXMt+PH8CP5ljyfN1NHzgqNL9Yh++7ZI
         S5t9Lug6La5reY7bLz1GRaMN8Jdr+xyXZidTcD5ydN77cQ/4wfA+8YrccZFkpT139fAq
         jHMiLo5AjjobISS4cpYMMoJQZvK3wFlGUR3JWT7r+DyvtvI6LaDiBL0nGWy309vPHQ1B
         LfMq87u6bTI1dGWdWulU25ZWGPYJYwrkfFDPB5aCCZyV/LjP8YgIdKBdfoXURJGxh5rP
         cawQ==
X-Forwarded-Encrypted: i=1; AL+hErFlSCJDxNSZyRnjY4V793xB26uvHaWH9KfAYpCVm9X9Tv7x/td0pOpV5j4TLU8f0NgDbwmsdUiid1QNg0XwcY9x@lists.infradead.org
X-Gm-Message-State: APuU4Z+PQEK7sAg09MPxM47p9SN7w9T1cZsYakad3JvTRPMXcwkhiF7k
	Xg+QpfVLW9WEaH+TQXn7H+Y9Bj9QzwedJ753b+sxqLAtr4YrPZRs8VZsdDh88N1slx8=
X-Gm-Gg: AZFdTZed85CkQINAl4Dkbi+P6Ko4wg18NXU5sQCIo+iRF10HSjb25C2tfgcXLsTnLvK
	lHSRCTJsn8O0n3l8N3Ln3Kq+BTfc3CYFji74Bh9oKWYmFcM27u6fNulgqptstjaDDzcfqoDJwFz
	AJSwN73NiHnzfR8+VKQaqMB4hoAPcgxLrSrbkA6pGwutbCw3KLoJ0Y7iyHIooeJhqs5fugHFGjX
	mo3nFy9ObEF85rv6edoj4pIknXdGtbLVfD/8w0PZXgqWddnbU9UcV5ssC21ZzjXZi/4FB/r8GYu
	3KyQkFcTmQG1FU7SBC4Dzrt3eMGSm/4pTOZJbGgCOF+yYz53NVuWMD6cTtz6jYYIs8BrxruDt2b
	gcegplBPRh/QdHnUuwYgRKjl1sdKQOYTYsbqkCN2cQiXDPiMgGB3nGXjH2mPtjtmM9jho43MCUt
	KvI8cMhWcBsq0majemAqkxbg9hwdyB9qfYAduyjiOndhyZAZ6kd2IdPxgb6b+DLepZrvZqkBRSp
	3CuwnzN+N7sxei3yckyiReEIIw3kVrW24mJT8XeON+5b7mdP3yKXCOfDBUC9IOc1r2PtVVN6mdY
	0oNZFitcEfq5hEwByaOb9aqRX4+qFMT/qHP2hFpg38O7VIE1u8iFckkMcoyZtc+qpBjsjZgyIgq
	fpI8DA7Srr3fqYPAy
X-Received: by 2002:a05:600c:b8d:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bbeb8b8b6bmr55368415e9.21.1796406669723;
        Fri, 04 Dec 2026 09:51:09 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea285a26sm66136965e9.7.2026.12.04.09.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:09 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 0/2] pwm: bcm2835: Convert to waveform
Date: Fri,  4 Dec 2026 18:50:57 +0100
Message-ID: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=764; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=nSNOGxh136bVYPq1Tk/O1QdRUWR/I3dIdRRZgF98B4A=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2Brc2jmYHmItmff76BkfGkCRwTo3N29LErz 0jpc/jjtQOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9gQAKCRCPgPtYfRL+ ThjlB/0XO+Yx5JfZKFw6Cab6xr+9F81dZMa59BYDeYJ6b6gNmcHQc6Ao1V0QgoT1wVJTvYnb4VV DYIkvMnD7E92BRZKtdD9AcVG4m5Kg3WGOni6J42yhSPgDVwPLveNjTVtu64/zK/sLVXgArF2F0a e7IcsdUXapyRKwuN6rTPBSH+VaIWM8nhrayM/e3CZCbq/PfCP3YI0wbsWxQM6fQ7ihRnMgn6LJp KXJ0BzzDrPMtY0jl+wRv6fTPxiKes+TQJlGPrvty5N2DBoWw8Cc+zxQCmOEZ5Q7tj3WQRlIdbVa N27fQukx4AKq9FNIYHwei7Y14r1pA9ZqgEmkZHGRcQ5IJ9kB
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095242_054020_A638C730 
X-CRM114-Status: UNSURE (   8.96  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I have these patches sitting in my worktree for a while now. I didn't
retest all the corner cases on hardware since I worked on the changes,
but the behaviour was ok back then.

Maybe the waveform parts in the core will see more usage with this
popular platform converted to it.

The nice side-effect of this conversion is that libpwm now works on the
Raspberry Pi.

Testing and feedback very welcome.

Best regards
Uwe

Uwe Kleine-König (2):
  pwm: bcm2835: Adapt register naming to BCM2835 manual
  pwm: bcm2835: Convert to waveform

 drivers/pwm/pwm-bcm2835.c | 242 +++++++++++++++++++++++++++++---------
 1 file changed, 184 insertions(+), 58 deletions(-)


base-commit: d323c02b23e6fb5fa793da658ca11a50d9dfbee5
-- 
2.47.3


