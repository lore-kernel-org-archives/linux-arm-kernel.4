Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4CC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 02:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09lNIAG8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9fhlH00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=; b=09lNIAG8Z1ugVt
	b+d/HZMN3z5BM8BjkJWVYGQ0OmrBBSrb5nWRK1CEl3y5NdfT18qA3b3PiqL7a9u1kfRtOopys6IEW
	8IYsI8C/TSyirGd+34lWkAjFsdtNM7jN+de6P0Q1+uIafX+YhfMsRcC6f3kXo8Ts1YS1guvAHqm0h
	v1vNr8c6FkAnxGU88GvgibnfHYRlNR085kEEsDLGgngSZ6Lq1g4Q5HHQR2Br28dJF63+BXZcOFTa5
	VR0+QZqqYWOrUGU3DOfMyVGi+AGVe5cBl618Ir5oYKu+yTQz+Ky4M5HK2wV4qmFeaTClc6v2FUHuM
	mwbHUpfxD+h0q2btSv9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1X5-0000000Fapu-2Lld;
	Thu, 17 Dec 2026 02:47:51 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1X3-0000000FapI-36Bk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 02:47:50 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b546061d58so655199c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 18:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475669; x=1798080469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=l9fhlH00J9euQ3pd4HU0ye/WGq2ndRXKLrXT/8FDn8ntTF3XQMqsOcOgovKww+2duq
         l2/71ayKF6tUqs4wt0xTXBAzw+A+Cy/1atIBaEI3u1MjwY3c98oeRjkLGnIVScwDivjh
         N8kM8LBwBlrNGS06gEgD+85Z8Z6yt2LhP/3b1T3XCHOe61XKHUcYucq6nsSsjBevYLGY
         l+fGuPyOiC6RfYDcBQ2Q0H9j1emuzqM3MX/2adCiJ2PvBfoQ98f1nKGZV8iyyYLRYovy
         NKqT2XYPsYIAcvdarDWJKEdZcFdkMmFb6cX+NpgTFW2+0L9kjMbANbA7rlB7ayerTIvD
         sf7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475669; x=1798080469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=jBrSDWw+Lq2yYs7ovduk1rwSbWOPrqR4lYYnKTS7vozy7FbvDsvy6ehA9K379DaF8w
         RzqkKyJx2ozrtQEboplakrgMf48IyDvqsFVtFpU4e4kmuWm5leLLDT4LNHUcL0SnXb1p
         41E3uXLlzBRxfrqICYPesF3jW4H9Cx0x85Mj8ryi/sstnoTGuHTOaAkpMg+prhI4svyy
         /JXMvakOhkyHYzDUQU92HRm1S7LoM7aTed9JiuClYF/5vMIAk3+eNcSNkP/pdWtUx9NO
         IdF6xGSVfHaLLwknMTiZY4VjF4yRdlWImxZ9xd8h6bzibLNEKNgaY2ChbIR7eyYxgz9A
         FAzQ==
X-Forwarded-Encrypted: i=1; AL+hErF6J/EuJ1ccn3yGO36Bv2A2iANlCszVLgk2/3z6TTdRcA7Wy47f4Is+fUAtyWuNshkuajI59VvjYe0atyU47ZDK@lists.infradead.org
X-Gm-Message-State: AB4q+uHvjudbL7QNysdbGy1mTAJ1fc725Fb0D2oU6Os8kaX/A9HH8Yk+
	vchCZ3ifggVlinTxck0MQTLewZmEaZw8EuXhAbB1IB4ESe9E/nY1fGUf
X-Gm-Gg: AZFdTZf1ac+/oKrXDoGrZESl6ve1Lv6K3gGdVsn/DN4HSoEAZyK3Z3T2zLt+DTfSAli
	bXjjRLOAWfcxVraUwe8vHHu1ERpUdoYRn+kAgZM0PFktcNLy9lcNGB2kg7aonJcYy6269ypdC+p
	8sSF3sZILQ6NP9MMjvPofxvJBC1OKuziT2FL6ACnJ7YAegATDurl4ebH71PgCWa9w2lcYkQwNP1
	ZqhYg2oyLOaOjqiPpqKRN0GVAqhHWlHVsSKHhujdkzd82Xv6Vd1AA1inu4dtp84bd9aaUC4ngJh
	x5Nd8mieFuB5LCQl5hty9CDkKEldQN9GWQIbpMERnxIE9tHx8hMceyz+axPN/K6XJJAE6QTWm72
	Np8ur1OR8SGI7iTI9Sqjx1LNyc0EfNQbQccKnhoFIrd/YG7OkMD7qgX9Q8WCXEbb8xECdenZGgF
	dzEN7HGHsGcuSAKUWitcwcVFlFnh/BDJ/bGrymUK/5qmfVWCzGTTWhSHrnzNjjRMSHznSZt964Z
	Xz0EuqRdNl1J/NGRKPfc0oxTZ6AGqUEAXfoE2O6xfjkYtAQCzbQJ1tm5uqH2qG0eYJZmd7iva/N
	ATvdYWI3Qve1MnN2UKl92VuN6/98ZRPld0RTd2deqm/2vayx6Ccp0+Rghrulp7Du3ZX/8eoryRH
	UZ0E+uSniB8I94ir95C+M7Uv8ZRUvkIyCVrerqA6uAg==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1bc0acc38a1mr361487c88.13.1797475668649;
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm14812212c88.2.2026.12.16.18.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 02:47:35 +0000
Message-ID: <20261217024736.2227605-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com> <20261217001735.3242899-1-midgy971@gmail.com> <20261217001735.3242899-10-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_184749_773008_72CF8BC8 
X-CRM114-Status: GOOD (  13.11  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:17:31AM +0100, Midgy BALON wrote:
> Re-attaching the IOMMU domain on every job toggles the rk_iommu
> stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
> attach the job's domain only when it differs from the one already
> attached, and keep it attached across jobs.

I tried the driver part (05-12) on RK3588, a YourLand CodeBook:
rocket.ko built from v7.4-rc6's drivers/accel/rocket, with and without
05-12 (they apply cleanly there), as modules for my CodeBook kernel
(rc6 plus board patches; drivers/iommu as in rc6), swapped between
runs. No DVFS, so the NPU at its default clock. Teflon, per-round
medians of two alternating rounds:

                                    rc6            rc6 + 05-12
  MobileNet v1, Mesa 26.3.2         13.53/13.56    12.79/12.69 ms
    (29 jobs, 200 runs)
  MobileNet v1, Mesa MR !47275       9.79/9.80      9.78/9.76 ms
    (1 job, 200 runs)
  SSDLite MobileDet, Mesa 26.3.2    40.8/40.3      37.1/37.6 ms
    (30 runs)

Same results with both (top-1 and detection count). 20 open/close
cycles clean, no new kernel messages, and my out-of-tree
rknpu2_matmul_open tests pass.

An ftrace of MobileNet with Mesa 26.3.2: the submit-to-done time not
spent on the NPU, IRQ threads or job hand-offs goes from 0.82 ms per
inference to 0.09 ms, about 25 us per job, which fits the attach this
patch skips. With MR !47275 (one job per inference) there's nothing
left to save.

Tag on 09 only, the patch I measured; 05-08 and 12 ran with it as
prerequisites, on their normal paths. Not covered: the timeout/reset
path of 08 (no job timed out), the error return of 12 (no job failed),
and the RK3568 parts. I haven't checked sashiko's points on this patch,
including the Critical one about the continue in scoped_guard; nothing
in these runs showed a fault, but I can't say whether they reached that
path.

This mail was drafted with Claude Code from my logs and checked by me;
the numbers are from my board.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588

Thanks,
Weihong

