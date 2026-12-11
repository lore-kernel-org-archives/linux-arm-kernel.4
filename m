Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A7A606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jNg77u5V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O6n6DlSq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=; b=jNg77u5VgqvJuYVmMbI8tfNTjj
	dCa4GkVkTCV5aqVyvnuwnpyczZfY5gYoh+IJI2RsD24tky3KArqN4z6ODGuycRNkphvicIV202yel
	73hOON+VCaBtH7ewr5Ipfmyoe5brBKI+HRqRXmpKzEacj8Sif/7D4FwvZtEbFKSopoiXrFNgNYabs
	OgVH9BI0vb2RL8DQqRPWRym8PP8Dct9Nfh6jFGRLgxMIf/JMrmwn9B7czEN32qIhCePsMEVMnTfEI
	7HVcZ9dxWYyV10L1mByqfpMAvyShig4+MZZMWQ5Z6Om7XNx3W70dRXLqpNHqmvg393uPQpSfTpx8V
	lN58aQug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtuH-0000000HPg4-2ctz;
	Fri, 11 Dec 2026 06:15:01 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtu9-0000000HPad-0cZv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:14:59 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so316984a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969692; x=1797574492; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=O6n6DlSqQbBuHlgf8wRE1hMmRyH09GGDzzttoIM8CyYDO5+Yqkx88OjgFa9ouwrznd
         i+4rYcMFeee5p+4bfyDydauWCQ8HzQjmdvOz9qCqP8C/1illaREL75Ma1jOxI5JRDA+W
         85u3b/P1Nstil3mtIi3k2fr3h530ppfhNnYalyQvgIN0PSG7TniG116DPhjmKl2R6JNk
         oQ+W68x09PPQdyoU/KOejASpzOxBh44yO/5VQNij/7knBQJ1xwQGHnd1AkPZTS2Nls1s
         pck+GB5YzKGzegGwzXysxTh95LCqGe5MoDXR93nU8qS4w7109M/FXwa30HqH79paTAhJ
         2AxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969692; x=1797574492;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ay0OmhA1C5bSiLXhASo1rt70t5QljTfu4vb+ur+g27M=;
        b=nz7P1JlnYHluAkg4qEzCCtUYSBAVmUmT57QetpqxPcQLPpCgi9BVRC85RZa7zxUWIt
         8PzKDNLqQp2/rTPGusGnh4p+UxJJkdgrLiuEMqEzjd4eirVlxrVYjxnzPmrMxAMOgiX6
         V3KRI5NCD2z5rjgbv3wPtXMFwwGJPB7anPA1ah1WOplBNSvRNy+T8CSgYp41H6Q1RaRK
         dXXb04NsAbXYo4bNu2/2x4Efh3bvsMFUwEWf5lI+zzwDC6XaGAoh+kEaFydpdOovisHA
         UtlRkbTkjc+6UtW4p07Z9pet2EUB5q0J6AZtFDFTxtDz2W1Gb9Qf3CZqpZMHWjnPK7Q7
         YUaQ==
X-Forwarded-Encrypted: i=1; AL+hErHiQ0ycKZZCh4vNTeh/SbpbChSst27G8G7zfhckyhaT8+UsiIGGAUYDgd7BLK1W/s6GUNnjjKITJCUkmiOdp7TU@lists.infradead.org
X-Gm-Message-State: APuU4Z/SMemWFriIXsPXTqieS/VS+ybhKiK/b790q2xme86iAMBWBIpn
	lZNsWRbmduVoh+gVE4nsMaiAuNAO77akBklIpb58/8niLV34XsMJJ9rKy5nyi7umbjQ=
X-Gm-Gg: AZFdTZcq7DWlEudFcC/H55tIY+d5VSGNO4MzI2kel1+PCIMnwM+F4675NdL2zxjBbXF
	XkjMxMtp4NGt02Y9eKLa6QxZ/vQ0wPs6NdX8Ac/V0xVZokQO1qRRHCt+tZdrHIxuYHBiyq4ljYs
	MGpLKroavjpSlOqug8LCknZudKDPuhFzeoaWr+o2TCrGf+gvYqFXHBLw4bFEwR+d1IzXg5xbbkA
	m6EwGEOeUpX1HooDRa1zbkFOe/3CtfGm7MaObb3HHY5HRoP2tR6tQAku22ceyYaqfmd5OA6nnFi
	xBiFRGPabXaXmAiUoyBiIoA0mU4U3dC6GE3uUqD6/uauKgUP3rrdRfZ9ltPI+jY887kwhBtr8mk
	S0LHoiXuXAyK1bzZLc4QbaUt+d2do41uRaZ8CeCsUL5hhrYhiDUsSfDezujJy66IJhnlAGaAt5x
	Mp9D0Ws6xhbs2pPU/Punf+kuR7K8bFj5hPUa3Su9c00YSes/00oWNFZx2g7/rcME6tz2Lne4s5r
	pFla777x+SSAAeI/839SXRtbuvmTJnacDDUAULv0/RWN8Ac+qLqDpfIl7Nn8Qb3zvo65BNmy6kk
	vOzVohUl5aE4vDKVwdwBp+yOAoHAbtdLCoiI8puSASXLpY+E965TwuOwVKz5juFGhkNYFUQW+R4
	1ZLpbQyXtIRVjUHt4ccOHAI3srnqumQvY+LM=
X-Received: by 2002:a05:6a20:734b:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-41f31673f3bmr1601893637.26.1796969691978;
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c8b55esm721300a12.22.2026.12.10.22.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:14:51 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To: <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Date: Fri, 11 Dec 2026 15:14:47 +0900
Message-ID: <179696968787.51584.15403150573113214875@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_221453_327335_84E96B6F 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

With the cluster idle state enabled, pressing the power button to wake
the machine brought up the boot menu. After Linux started, its boot ID
had changed. The previous boot's journal shows "PM: suspend entry
(s2idle)" and no corresponding suspend exit.

I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
Image and initramfs, no RTC alarm, and about 30 seconds between the
two power-button presses. With the original DTB I saw the boot menu as
described above. With only the cluster idle-state reference removed
from the DTB, the login screen came back and the boot ID was unchanged.

In a separate instrumented run I kept the cluster state in the DT.
CPU 6 selected 0x4100c344, and the diagnostic code substituted
0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
path returned 0, the journal recorded suspend exit, and a power-button
wake brought back the login screen in the same boot.

This narrows the trigger to the cluster-state request path. In the
failed run I have no surviving trace of the argument passed to PSCI
or of wake delivery, so I cannot tell where the reset occurred.
Attributing the failure to firmware in the v3 comment was too strong.

Best regards,
Lee Youngjoon

