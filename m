Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C41606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R/Aj09eI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZeSB6R/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=; b=R/Aj09eIr/hshI
	aW4iiENqApiXPi3YFujvWnslFlTJqeKUcpJsH+Rl0NdHSb9+coMzhizdQlW/DPlDuWwOzFWKWIZnm
	jjB5niMHrU/YJf+elTOOXDndXi7fCEu8T4lK0F/wvi9tUDMcKamTgL4PrRfC9HJikt/pSTb1RCbnx
	HXVFHFTKYsx56qUMwUXfiLKgVwtgQe+r7JwwyUOPl1l2+GftFFNNMaZ/Cifyvp1b9JCUPayVy4/p9
	jx2mY/u6DkK60+eQGAUiOeblWN8WvKkLOFS/Ie4LQyfE0o55UivNOgidGZSdWEdTBbKXHfk+NMF7U
	cLS7iITKyPX7shfxtrjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhuo-00000002Fyl-1xuF;
	Sun, 29 Nov 2026 16:38:15 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhul-00000002Fxu-348i
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:38:13 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so78898235e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 08:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970289; x=1796575089; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=nZeSB6R/AO+78EfjLAABhcjPho9Vn/O8RqNxCqlgPScvU/Fzr0Uc0I3sWXZKZ5XdGO
         rgjjA620lCZTEeEdAryz2J88LruUSPO1KT/aJ3i8H3pTNzaWMJYZoITj8m6WY5P9/tAH
         E8wZbPN3QrTYeN8JCIKvsq9Qnre6ujTdcIQ1nTH0THQurjD6jnngb7glduRxNrVwfs1M
         J/BTx8YsYqm2vRTlNquYm7THE9Xv9MQBvTY6RvlbCp0t3Kxt5kbydZ4V8zEMrwfzKPKU
         3wo5fhwTmMtohw1X+JYA12qQF0KPr66kq1irKxF8oGRTcJuFTsyfVNfjFbzsxLzEw3VF
         cK7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970289; x=1796575089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=x6n8oloRXELCX748HwzC/5QrDr2FoWddqLHzzwqJ9rn71pEOhXBcCPEsDC54qxXSe8
         QuZKAF6Io/JQ8gQFwPuUrthA1xb+4BwxTP0TRKYauDmpFXWXVVKGyEHcxiGinW5SqzCk
         G4z7JNPRnHe3sRy+Yg1WQAktanYHwpNRWFybLf1c2lDM6Z0FH5E8/369FZi0z8StJyg0
         fikiD0t32HMKXYrq/MgIHWTm7CWiEGzoTP+pkVIQzCGpv8nEtqRRufGM3JDHwYBPcmUt
         F6hoGfy05hc2ucykX/iuJGKK3J0MseiMS0isVTsyXVT0YZXfoln0VqxWhJntxJPVawbl
         kwuQ==
X-Forwarded-Encrypted: i=1; AL+hErEpGGcjNzIcruRyp0ndb5zcL9RkmsbrQBxRy9z0rRPziUvqgMYcOpU3ZWQ9cuBy+F5/ifzNMviGZSWBZoFW4peR@lists.infradead.org
X-Gm-Message-State: APuU4Z/jZB7D/V+DElhgJJJJfyxRIJ07zb6EZrO1avj7x6jBExMzDnzW
	pHWo0oIvfufFLS7KoDbKwYoGYU+42Ho7YsN4mRLuCd2qE1ksOCVFRwaSqQVRXOaHUfg=
X-Gm-Gg: AZFdTZdPKm7aPfZ1A64tGGYZY+AOkAXbL/pGtR4AdYFo8+T1wqoa6NYgQh4bFT7cWmx
	XHKExxaH+dHT/zsACzokpF5cRP5AWL8DlkC5W0PxIHbLzVGlhklNOuSmhU0jmBdZonDpSgApvuE
	k6O+JQ5eGElTyiSg8TwKie4OaMz7YqFvPae2rBnEoTsQfXJ4Mb0+qbZiyCiutjEhPtDKYyzBu/V
	8Zml93yAVBAWKmEIPufi4jKCjN6msI38X3Lupn7EapwoltBxH7pMdyGAqZ1RsW3yMHUZa0e2rb4
	XqwY3mqhrE2ie1wRHjNYxnavOpzmXHqjcxZ6krIEMf8NQS6xfmQ5DnvQwiUAOuGgG4kDarIAPDs
	0lZFPZHJjbcfg8ODm7LakIhlCBUt/x+a3AFdHcpSshWJAoY+8lRXsrHKQP3W6FyjAPDU91P84qH
	wNH5eQiBOogoty+mpthNmE7dTs6uyfejQCFJj+7Piag89culodOIX5RBoPfpZNPfhV0FnJ037T3
	yLJuSLj4K/GygG2aUHXoL5B2mtNViYzVfuHQ0zmPl/FciQMBgwjSxbecnHavjsEL0AN6dn4II35
	9wEfZKIGiAVv8cPbGgjHtvgaudLRbWclzYAXCBXBwA==
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr599783345e9.27.1795970289183;
        Sun, 29 Nov 2026 08:38:09 -0800 (PST)
Received: from localhost.localdomain ([104.28.179.233])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm900861855e9.3.2026.11.29.08.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:38:08 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Niko Mauno <niko.mauno@vaisala.com>
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	michal.simek@amd.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	jakub.turek@elsta.tech,
	andriy.shevchenko@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: fix oops when disabling RS-485
Date: Sun, 29 Nov 2026 18:37:58 +0200
Message-ID: <20261129163758.146604-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261113145000.17691-1-niko.mauno@vaisala.com>
References: <20261113145000.17691-1-niko.mauno@vaisala.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_083811_777396_CE9D5008 
X-CRM114-Status: UNSURE (   6.06  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hit the same oops on a Zynq UltraScale+ RFSoC (XCZU47DR, arm64) when
minicom opened a uartps port. With this patch on 6.18, disabling,
enabling and disabling RS-485 again with TIOCSRS485 on ttyPS1 runs
without an oops.

Tested-by: Eli Gavril <eli.gavril@gmail.com>

