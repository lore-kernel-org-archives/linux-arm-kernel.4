Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D85606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 23:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wto0obe8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBKuAzUG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=; b=wto0obe8xTBaHL
	KtVanI/R3X++aGJp6ukZAryaLchZ0QQfdm3U0l73eM3MmK8q9bRD5rulbgfP4WkCMYfXT11J3g1Wa
	NjVhkFDzBj+vkLVEFNuo1OxsJL6RNTK4RbE0PcwLjxUXHlxPnVXh2ZA0KUko44ytKZhnHUjhdhMdN
	auvyMoa7ksplG7iiZWyyJXhNzxiL/MT3rE5D7l+bgCFmyGOuyohyFqOcmcj4QlL6NbnNeg4Y/+0wW
	WPMfyOr0mrBOv26a3yEMNqqOY2D32dCfea6u/wHlz2RrJFjtJ9B8eEM0O6EZN1BL6azdWXBChcXN4
	G7YJIBmuWZpcFKb79GRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWZg-00000003kQx-3pI0;
	Sat, 12 Dec 2026 23:32:20 +0000
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWZd-00000003kQ8-3nyP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 23:32:19 +0000
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-55d2b4a99d4so21745481cf.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 15:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118336; x=1797723136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=lBKuAzUGjp2jS2gpuhi4lfHSEGnmKchj0beW0eLeu/4SEtN9v8os7JKN9J6gnas2Kp
         G5hgBJf1BoHjf+bL6aOpDewjW8fWHcvqxHY7fa5LUZT9qsV3CQa3T+1sdY4Obd6EOLTq
         1uJXtJjLxOLXdDjLFfF+tQSxRrNwIDkae58BmozO0K/gCdUK/S7F7CFub8LsRYmh1o61
         PMzpiGZ9ZQLazj9O/OftRGhma5vN1bs2jc4vsUHiAvdyGcqSAv4MFCqHmNQ7sk0Kyj1t
         +jcQ4Di5+FRL/flhTijLWBydhY0kvA4IgjN60Hg+a6X4QDKqteNd+vEtpSRE7+w1zycN
         s6uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118336; x=1797723136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=bk5X/eWnocGvX/9Z0ug1UY6yEnIrv1LzloyvBxjvXHOqL7Ku2nxDxfj0yUW/N56Sz6
         YUOM1YEjxpu11Blo2yB0DyyKkrPkjGeUJKVXkvwy/6z9tooV+ya9Jh6kHXR2F0cP35tK
         wQa1Ppm4JWAwioFrCWYjc+jTUyzPHa0N6nvoW90I+AxlIvGeU+JKhMWkGmRlRGpm/mxS
         3XZgy4FmjtHbuv18BPKRJhjkrpXY9lgTa9WRnDdM8YwMlRsr5RQ9F3lnsucQWhTv+vUs
         3umzX7tUz77bTjKMHaIJVrA9Ga59Zy6vbWN9dSkEeZ6yH/Z586cpkZGsF3O2WIG/cryY
         mOTw==
X-Forwarded-Encrypted: i=1; AL+hErG00jHaaJedmu/n59FxNfsZrV20QPyJkMKmKf1IWXt5c2ewKhFry0OWtpVMZRIoqcp9VAMNuMHO6gWhfz2yyU1r@lists.infradead.org
X-Gm-Message-State: APuU4Z/u68YiW3CIvIflcyatdibd+bRTh0JbNPyLjDujzygCt5NcSSIy
	spS3tr5y6ohCShSee/Bhaz9Bumn2aVNioJbjg6lbobsrBSGY7D8vBsWN
X-Gm-Gg: AZFdTZeH+GiyrYvNM9be97+bOhXULgoMQ4zO+6GzmjNYjZeszk7HBJozwxQIg9R68TF
	M12EB+bldeUjl9uu8o2VruJDym0PZrL+YGDnsyeU+jY6DfGvp6T+5YFAtFXZbzGU9870SyUWVzM
	ZDhJTKeeag4hiWY5mzc7jeLNU7Lob4FFQG/p3HEtdcBhHUnulDO1EHc+M9O2qevNPjlDquc2NyX
	ORLT+uWySHFkcYE6vSObqYeI5dxKPL89X3s7BvRmLom71NuUh5z7swa6nfy9hf2kEeCs4G4MjHz
	WAW923VBd+oG3cawo/CPYw6061c+hVG1P2okYrweiA3wwFN7z8qeKQvGPxYq9Vuzo5Or45JH4DF
	Fwi/3WprLCIAI56p0SNuWdEDcP52tHXouwJp1s/L0UUr+s5DaDWDGw+RdYyVvNtqDcpzzt26ru2
	sFGvSlHFcPt4oGvQQ6MrPFkvpmaoNwBgSGsbTADa4yRq+1azIx4U+VgHufYtuNYqxNZhPZSDn1K
	HhbUUZ61nLKddqWQocgR5yv1Hr3I7gs+8C/TvOhLlEjvKOFAhAYEOa3c6t4QbjiUjuAkOhJk8EC
	1qoN2gjdPQsMXnfsZ//Ou9WhxrcylKaqRPAP9XONkKEMTqmlJhvwflkDrupfDbvBfQrYytAGwCp
	eYVsgBYf6A0GhFd1k7L3NBnqDwyAkI1eKvjQYH9Bl2w==
X-Received: by 2002:a05:622a:7593:b0:55e:af3a:ff5f with SMTP id d75a77b69052e-55eaf3b033amr23689481cf.5.1797118335920;
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
Received: from p620.localdomain (modemcable175.9-80-70.mc.videotron.ca. [70.80.9.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a514sm1458686d6.3.2026.12.12.15.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
From: Alexis Cuglietta <alexis.cuglietta@gmail.com>
To: aiyengar1990@gmail.com
Cc: badhri@google.com,
	heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux@roeck-us.net,
	heiko@sntech.de,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay short on a re-queue
Date: Sat, 12 Dec 2026 18:31:22 -0500
Message-ID: <20261212233122.2815174-1-alexis.cuglietta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
References: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_153217_989303_D12C18B2 
X-CRM114-Status: GOOD (  11.55  )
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

Hi Arun,

I independently reproduced the same TCPM timing issue on an
Orange Pi Zero 3W (Allwinner A733) connected to a UPERFECT
18.5-inch USB-C DisplayPort touchscreen monitor.

The display remained black after boot with the USB-C cable
connected, while unplugging and reconnecting the cable restored
normal operation.

During debugging, I observed the PORT_RESET to PORT_RESET_WAIT_OFF
transition taking only 8 us instead of the requested 100 ms.

I applied your v3 patch 1/2 without modification to the Orange Pi
vendor kernel based on Linux 6.6.98, without applying patch 2/2.

Results with patch 1/2 applied:

- 10/10 warm reboots and 5/5 cold boots with DRM connectivity
  and USB touchscreen enumeration.
- All 34 observed PORT_RESET delays respected the requested
  100 ms interval, ranging from 100.023 to 100.162 ms.
- 5/5 USB-C hotplug tests restored DP Alt Mode and HPD.

One hotplug test still resulted in a black display after two
USB-PD Hard Resets, despite subsequent recovery of PD negotiation,
DP Alt Mode and HPD. I am investigating this separately.

For completeness, the tested vendor kernel includes pre-existing
local driver and diagnostic changes, as well as Device Tree
changes including the self-powered property and a USB 2.0-only
PHY configuration. These were held constant for the before/after
comparison.

Regarding a possible stable backport, I also verified that the
patch applies cleanly to the official Linux 6.6.164 tree
(git apply --check, exit status 0).

While I have not runtime-tested the official 6.6.164 tree,
the successful tests on the 6.6.98-based vendor kernel provide
additional validation on an older kernel series and a different
SoC platform.

Tested-by: Alexis Cuglietta <alexis.cuglietta@gmail.com>

Thank you for your work on this issue.

Best regards,
Alexis

