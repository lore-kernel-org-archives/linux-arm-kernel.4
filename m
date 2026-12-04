Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D10C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8GcZAU6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zw6fS8kl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5bUpbhKXJ1UsZ6P2ioL8a3GNTbZGLaIGtNMTJBcGzto=; b=x8GcZAU67ZQ93I
	pXwAuO3U/QnuySMkyfIHrB7zjbIi9JPTC47mPY4XktGFks+QSVwU7jWnd2/YesFMMT7WhjtZmbXOd
	EHH+6zOorVlPYYLCt53a2tSr85YX5KQ1s2/sQnVzjdTMgPA42VuQBnp039AsrHUa/aj/R/a905Tx+
	KTqy37B8SkE0yAZb4LHp2kvrN+tfKVojmiEMiJpAMsqFDoperqCwi3lnxXj/f9AAaOWIvz1DcyIra
	VIQxmgtzltmY9O1wM97m32bUGBjMl1aKHl5HWstt5sDQ4aSCD+out6V707+ORrtkLBlOqqtQelWbs
	RX19n3e4WP34iXl2G7Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJyb-0000000GWyE-0k2n;
	Fri, 04 Dec 2026 03:28:49 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJyQ-0000000GWxc-0bgm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:28:47 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso253441a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354917; x=1796959717; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bUpbhKXJ1UsZ6P2ioL8a3GNTbZGLaIGtNMTJBcGzto=;
        b=Zw6fS8kltQePArWLjK4pnIDUSn8scJ0ySTauVzCpjhmHH3Y8yEtJYJraG/zL7RV+Dy
         3iEQsLND2Ozen6C9cCZ7kJ+dsqbVhwZ5Gdhq9C6xA8RowZJuhJuy0bv8W0S+E7N5Dm6a
         0pP7R6omPnvqdfpdyEn7DiFUixKQ5i7qZ8jDqivQWM9tB3PJB6Q4aSZ159LEpRvbzCAc
         yehJeyEAtPSADVY6dPh6mjufnZOtGofqUK4sPtql+F6iPNAQxmasAe72q8kAqX1tQ2OV
         iS/dclvjqGwCxWJmm9g9b+fIjFMFYDN6xyDWwh6LHSi/C8foBo0ErvSSl/xDXk9ILtpn
         dyhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354917; x=1796959717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5bUpbhKXJ1UsZ6P2ioL8a3GNTbZGLaIGtNMTJBcGzto=;
        b=0TpRuwwjPFYS9VswVYKJ1WzJGbiVxP2QAqSv/xG1Nhx3wbeQapLa9YLzIZyi+Jz624
         sLZQY8ZQWvnI5xICN4iJzm7tmoega/K62pL9jKjOSTGM9Yhr/3x5vQU5yXzzOIc7MeBm
         YklQVYUSC2R0wp90PgKQ73nEZJXDaRlJlcIvyTZaTZ15aO54N0Nr9YSOLcCF74rKWPuD
         jWpU8pax2vhyUQ0kHlmfPpNrfUu/ORQ2GYse0YqI0Gq+jpWSpo+1Ae0cphKmneyxf8T0
         KOrSrJpxdfX/ZYRSurFCtG4u2zV1vhvan0lw5DzgpZa2YSYfVCAqZ4ux8XMOeXGWrlTj
         vRNw==
X-Forwarded-Encrypted: i=1; AL+hErHTgQrnkcqmBDp1ODLaWUcZoB30szVax6DDpwS3ekA61Gr/otUY+qxaFv01nk5beTcv+WYA2MTS9M64RXXjieJc@lists.infradead.org
X-Gm-Message-State: APuU4Z/KurZrpsjsGLUj5QOp0TfnNMnHOVW+HHJiWIcaQJFD+bzJB8XT
	18+Q7YcgqgZi+AOtVaurwnKf3cTlvxmCLMatEfmX4x9M+Zgmffhrw/tb
X-Gm-Gg: AZFdTZd4kjsWkxiSGF9KTh5Bb2vA48GK0Au/HSRQ30sUc1iic64eP561vaiX0V6yk0A
	UFdU85wJwkg1SJbE0dQTEqoCrbbAouaUHmv2345y9Va8RIBkLHhB63Lfdg6+L1T0syNzRidsZru
	yJPYEpZpxqCy6idcZLKWefXktFtzkdjupEZr14kLofD5/9CWwsyVSdG12i/lnBDRgIeRCfrKabM
	o1OEyYMeZVUs5ogz/0rsoNK5u9yNQEo4CzeY05FXRdZ5tguqpbz0vRE4EWRdULgf8n8b1DDkUdZ
	wv/OXZ02U3Kwkl8KcqxlW/uvL/4LXzwXWGncvzQbZ/pHoCVHXLjqcVVRuJ084UCcgq9jMMeeJOb
	JwfPNJOpOzZkZrD8+LemdmfrtKBUw9fF/b072FIJpHiGpjpz56vEw+M0Q+M9cIXb162+U36qr2e
	YJVo9as4k5lAKmjnA0mWI5J47mauK6ovibY2KA0QnNg9tO37U8dCNobxn8aTMtQu5LQZLpLBLNa
	i6yQQspl3krUUxPKehSzdZo4gfhzh1Mvo5hbeXlNKku6OX6KV3xOegYCJEEruLbj1HYanxUYEMv
	DJHgruOSf0MQQFdDpc9VXmZDmFlextNTdD9y4latjPUte/90AA/jzZA=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr477950a91.60.1796354916917;
        Thu, 03 Dec 2026 19:28:36 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235c40e5sm425194a12.16.2026.12.03.19.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:28:36 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: ben.horgan@arm.com,
	james.morse@arm.com
Cc: Ping Li <leeonion.muyu@gmail.com>,
	liguangshuo@mail.sdu.edu.cn,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com
Subject: Re: [PATCH] arm_mpam: Free error_dev_id when destroying an MSC
Date: Fri,  4 Dec 2026 11:28:31 +0800
Message-Id: <20261204032831.3091380-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <c02a5743-281e-4581-8acb-6f0071fe4959@arm.com>
References: <20261027111914.850854-1-leeonion.muyu@gmail.com> <c02a5743-281e-4581-8acb-6f0071fe4959@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192845_641053_94EDEE6C 
X-CRM114-Status: UNSURE (   9.83  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On 03/12/2026 16:15, Ben Horgan wrote:
> With this the msc->error_dev_id is still leaked if the probe fails. As such, I'm planning on taking
> https://lore.kernel.org/linux-arm-kernel/20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn/ instead of this patch
> even though you did post first.

Thanks for taking a look, and for the pointer to Guangshuo's patch.

You're right - mine only hooks mpam_msc_destroy(), so probe failures
after mpam_msc_setup_error_irq() still leak the allocation. I've read
the devm_alloc_percpu() version and am happy to withdraw mine in its
favour - devres cleanup covers both the probe-failure path and device
removal.

Glad the bug is being fixed either way.

Thanks,
Ping

