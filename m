Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4321C606A604
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqU6yGqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=; b=wqU6yGqDuznfGW
	PwDjC/xDGoeFofi1kZL9GUdpTjYw4v9F4e6R3LpK/GMKDVz0rfClvqr6HxPKXjlLI8BPKRqBMXOiV
	dDcqXHQae3L8VqmSqdwduegmFiFNSkyOM+Rm33kCLSp9FOPkbkFmlyVwGDEI8onfPhLktXHBJi0mX
	F+hKFAPrPnro0GWIWFp3i23FGmVzVYgVYyIZxpXHAVOhI3Xua4q3kouS4mfvdGKR02GZxlTBmKpy5
	pV3Aw0oBS1ygRVGOZ4OI1VSuXlK2QEFVsRp6m8uqE1rgTLsgBHDljY0Gllz2inUwvo3zWHenAkCcx
	h8GhwAFJ7h+rbSkB5UsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0W-00000008vs0-1cB1;
	Mon, 21 Dec 2026 18:21:12 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0U-00000008vr3-1LXD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:21:11 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso364855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 10:21:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877268; x=1798482068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
        b=bAm8bwwO0BgneeYxTrObSxorpMA8/0/d0jlFpZfh1voLNj55XO7rBIYedQcHYpW+V6
         Nwa7Q74QXTgK15739mDA+bkCBXm7WTH7sUYSU8q/dTHzJV1JWtREZiLV5LwQsqIsZz8D
         b6tFVh8W0Za7oTdlG++VcVNbFxtYR6CKyIuLwJsO3YCC3nbjEDA+/k2/sQjgfc0XzUuH
         8WWklOfBudgv7HAED8BvaP8ovfBn54UQJN0ZMnF+Gt1YGFVT0U5SPLD23HiEQlH2XduV
         FNe/anyPsDegZW/kn6OXQOTNI9OVcgeRWAsd5n681Q8+8dOfZgZwfqwNEnTYyOBGY8dv
         KdTQ==
X-Forwarded-Encrypted: i=1; AL+hErFjEssSU7We14SFVDGIV4vlh04xVSQuPgAsZFP55StLW1h4JdQs38oxEq9yvvXRUbx7F6WolaMF4tz2Q5/MHLDC@lists.infradead.org
X-Gm-Message-State: AB4q+uFVdxt6GIkUshiLp16rnjK+lPC1cSx2B27WtviT3TR5UYTEi8zn
	plN9bRDA6xxA1gKCwFw4SMbBRoj6BLXUdg6i2k+56jYVsvdLNYg+5Kpx
X-Gm-Gg: AZFdTZc/YoSieWzbR6aVfWznU2auJUHRQKdBK8DliTR02Itbsb89YUTpVLw6+Tg2jOw
	S+GbdW4iFUkWg8go89e3ACpdNbGGLa/UttBsN7Uy6ERIITEWMmroPtsCZ5hsEb81Ycy0TGYONv9
	YuczKOiGg0CdavftLzpQtpBgweHlqp8EO78yXSDmqDH/6j3hoS05lBX7uAvXa4RLUtAChUsTTvc
	WaoavkhfzCwO6/fWDEbF69oPN7+Wj7K9SpFH6WZMzujJLpfUVOXL27+wWK039/RocKqrUrXZgts
	opAk+Bl1A9o1oUiGDy1WtKuCNsfjM2d5tQN4vsEpo/J71oP4TCT3mtw/JceJIg8TxDjOKSGgGGT
	9cwTp1EIMNdAIMho+5XHWGCwHXa0bZn8iKKG0pe6bKG7ZJbkhKjv95oVDhfHj5SyKUEmCjjJced
	UCODGFYIAySLOSRsgUBiXisIaeWtHElayAhR2K53T/SWMLPiWsABS0UYAhgHuRtYzw7jxnmDkSt
	rvYVlz50u9/+uSdfUUrawyYlWaPr0ZKJYIHbjmfM9wFyyI/ePTmZLXIcYRI3Li2O606xCgK30xV
	SPVzHyuARNCJNMHd6T1JOagznyShowaUb2ZXTW/OOfdGzRPwBZGzo4wdHxJrdfrwfVW9/oaYX28
	jYO9WjrtWoWBekC1Py5Txk6h1NV8rYkKxDrEnbaEjTTU5UQ==
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr150919075e9.25.1797877268107;
        Mon, 21 Dec 2026 10:21:08 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm211400695e9.10.2026.12.21.10.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:21:07 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Date: Mon, 21 Dec 2026 18:21:05 +0000
Message-ID: <20261221182105.634263-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_102110_405530_A00FB1D6 
X-CRM114-Status: GOOD (  14.73  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 19/12/26 01:17, Igor Velkov wrote:
> Lucas, patch 2 changed, so I have not carried your Tested-by.  Could you
> run v3 on the T7?

v3 works on the Khadas VIM4 (T7) with a Samsung NVMe in the M.2 slot. The
kernel was next-20261215 with pci-meson.c from next-20261218, your v3, and
my unmerged T7 support on top.

With pm_test=platform, 4 deep suspends and 1 s2idle all passed, one of
them during a 1.5 GiB read. genpd switched the T7 PCIE domain off each
time. After each resume the link was at Gen2 x1, the first 64 MiB of the
disk had the same SHA-1, and there were no AER errors. I did not test a
real firmware suspend or hibernation.

One T7 difference touches patch 1: on T7 the APB reset puts the PHY
register back to its default value. So my T7 patch will run
meson_pcie_reset() before the PHY power-on, for T7 only.

About the L2 timeout, you asked if the T7 glue or the NVMe is different.
Bit 12 does work on the T7, but when the link starts in L1 the bit is
cleared too early. I held it for different times before clearing it, with
the link in L1 (0x14) at the start:

  hold time       reached L2 (0x15)
  none, as in v3  0 of 5
  10 us           0 of 1
  100 us          0 of 1
  300 us          0 of 1
  500 us          0 of 1
  1 ms            2 of 5
  2 ms            4 of 4
  5 ms            3 of 3

In the runs that failed, the link was still in recovery (0xd or 0xf) when
the bit was cleared, and then it went back to L1. In one run the link
started in L0, and there the short pulse was enough. Reading the vendor ID
of the NVMe just before the short pulse did not help (1 try).

Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
These numbers are from one board and one drive, so I would not use a fixed
2 ms. I can test v4 here.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas

