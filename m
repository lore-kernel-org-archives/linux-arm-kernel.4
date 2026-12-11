Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uaX/NxFX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Q486jO3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=; b=uaX/NxFXYA5CIhPh5MiXCsrTsN
	Q2F8aAxljHBh31gqR+VOqrGk8Aks1YJXW1tf+lu80/o4D1GfJLRNZW6K/EloBrCXdwOIiB5QOm2W3
	F9KrYwVlJezl+ni+bpwQLZ0k43VOUeAKnFwvrmrywJkayDOHLneyVnPD3jP7Q4rQqevc4EYr+l10S
	+qGQv4ewA5DyN+w+/9FaSry4RZ5iCI+XtnGo/t8Z4189BMJ5UuKZgB0d233PJcIMaQ0hhWBquz1qu
	RJkQgT73ugdI3PIhu2uo8IhkkLTB2NPfrj0E7l2JQq5KrWqzaiaXIAA+rGqehTXOWTxSLAsrkBlGd
	dogik0gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01m-00000000iso-3qat;
	Fri, 11 Dec 2026 12:47:10 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01k-00000000irQ-38dT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:47:10 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce14f644f55so410368a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 04:47:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993228; cv=none;
        d=google.com; s=arc-20260327;
        b=Ud+JfoB6hM81LsYz9IBmOSA9QOybGQwkrRdT7oLlE3+opjMHDuyOzQByZP7iMX9KQs
         ZOzxp+mco5qAOt7I4ynXNbhvohF3SeGiUo86k2itKo/UFNSkR6cGvGfjct8eDvx/Rzz4
         RunYCgc1ByhEKcJZVuk+f/sd0+59lK5Ofrapx9NSoJa47L4KUuLaWGEpLeAuPIe2gnZM
         LZ/lHqquoCR2JKOXjtnJRzd6RnQnAW4UGumMERHinC27vL3UFeUHT1/LvEYYiT4T5ZWg
         aF39YKLDLZLmWzxVH0L6H9HDP5FHEIFqSaeDVqRyYH8gOUkEGsAre9+6eHQCOGk7sjX4
         nBaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        fh=LIhumY2CL4AWT6J+Z8BHir6DIhb/HYSliJ4lyhOjFZ4=;
        b=jdCZa38KTwxHsuW2abImk8q+oEx1Q3JNpbpQqqorWuE9FES/JTBPUfIPkU7hTfUrdN
         LHwAld4yVhDiZ5iOjFz+MT892ieTN8+woxWM1yDaDDzEHCuLRp9Q/ucCtZTCVqxttWGo
         PsXeEOfjlXfR2Dx88c1Xd21ytWDNEyb8bwJDyJw1cLacbZgqwi6tvqKTia6uPXum1lC7
         dCWE/0ajLFWoVmWqGHPnLt0f/x4k7JwbtR1oBpFz38H8QokuPSzJSTHtl6Rwnp7NLYS5
         vDbD8GsHm4s+89ie7XqGw7f5GgKRGSOKxRPvFBXaHQF4DL5g8C0GIj7QPUa7kS9ax/G5
         yzbw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993228; x=1797598028; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=0Q486jO33N3aFk/gr5plg/I90ykWKKPeFIAXCR6zkg632FvtZ1HZoWC7O3zpDyCxnV
         QtRlVZ2BfkgOeab+MRk5V+KypLrdroAVnzYxtHxk6Fx6dmyC1brGAARFa99RmN/3skOp
         uVKLSSH1pR6dywopD+cXAWdezmVN6Z6aJUn/bX0CiqtJQ+LqZ6B82J3s9sYK5pBi4CSv
         jaLhdh24YA/EU595Z3H5BGQn/QKqsO7NdXagUxu72pq/5Y26p1D4RFyCRHVA0qIdB36i
         28uhiwELjWwhZRtAXqYZP2Ymb8An21zny5sGeQ5p0vNAhqjW0CHH2XQS498ra3Hwqhnw
         JIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993228; x=1797598028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QHOKkC5D/CEv8+0v+vGSMkFDZ4qiZ7FzX1SnTAQ/9FM=;
        b=smXmoSSqCPfsYf+Cc6uJu+LHaSgqyK7MLy56LG7QK7m5YbtkxgzNwScVd5SUV0gBWh
         ElzEj3YEGPI/j+vVca7/DgE+C7a98yTqUk/o7GnKfNl4FjKROu707Cb6BE+2QlAn1e2h
         ToGAw7EVN2KKeCFvh71GBeIq/X2vk68VhaY7di2gLwuFRTlbX/nj5yHQB84bNfwfiMAk
         oEv5oAtM6b4c+Pzc7/zuZ+bzS4ZvgdXYfavBtELq6HPnjwna4dD6CVeW7bstRA9wWIWX
         Tsv7d+vNBb3lBUJuhGJSk25SiphI1jt/V+HdjLo7Ho9g5PRp0UZ288hYZDYwga6a1mDH
         CHmQ==
X-Forwarded-Encrypted: i=1; AL+hErFO7E8bUS/n9NOUU4coyjqccdBgyMPdbKKp9ol4KKwHXOjMlUWcHo/tsvUhH9PIp19i4bBEu62ZwJa6HoHVddKS@lists.infradead.org
X-Gm-Message-State: AB4q+uG63ZElC7i8pkpMoaKP0ERqGyR0fDfhnREWwtjft8FqDC/o8wdQ
	uxNUglJzYL4Svkzlq+87t1P5Ug8WoKQoiUIXoJiaTw0Db7zQ0l1pLG8l1JmZSREVJPsXGobuULA
	fRbaLjvB6E50+dqWhy4cO1qTIibo00yU8IQ==
X-Gm-Gg: AZFdTZdT0qhyFYcneYaiYn+D/O9CEaUZkxG2DMVqKNqhhjsL1Cs9iCOyHmLT9LF2g4s
	DbHe+xPWGvdNGaQGJZ+hB3faPQ/UCBGCX5PrY4jXouAH9XGKVyXsAMpFEZk/BkLOpvofO/X1WJp
	wI+UiRalg1p3y+DMzLPIimX1UOqcVTu6cL1gR11GjJAQzatwZXP2FVqWpvALDrbZsZh40DDngGU
	4DKTpKmN7RmkivpLiU1ZqfZKuTd+xBOAzu+LOrFFn5bMw7MkjQ+z+qnsI1+Hor6zqWlbuX/mXdV
	e+Zairn1RGr9Dk9eP7THrjGRAbiUJDOlh0JjlVtJi4TFn8+T18kMQH7MEVA4S8wVwKPACNhjuCk
	Obji9DJvWuniSNOGrArFGw5wQ5xICsk4u5bkgmdbeLWSoq7ZhRzvuT4kQOv35qNnIBwiQjpVGPI
	l060DPNgiksV5VMD+/9WDP3riTXbewCVWRRNhemcZRbRfjY1JHjYE=
X-Received: by 2002:a17:903:3b8c:b0:2ed:fdb:b37a with SMTP id
 d9443c01a7336-2f47b58fe3amr27231335ad.4.1796993227542; Fri, 11 Dec 2026
 04:47:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
 <wvxnbkdpSfydRP5z9FGUhg@collabora.com> <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
In-Reply-To: <CAABR9nE+YSjdWG4nLiGmZz-wtHhpE-cO4_4VrR3CL17v+hTKgg@mail.gmail.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 19:46:56 +0700
X-Gm-Features: Aa3M54pys_bMFiVEyfr7MWESJvawdlmRkjlMtg2EgS8l2-GMQAOiyvC6zGnMOe8
Message-ID: <CAABR9nFzOmWEd=S5Gks_NgRFMETNsC1bBSckUYnbCBwSohyq2w@mail.gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Pei Xiao <xiaopei01@kylinos.cn>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
	arina.kharlamova@mbzuai.ac.ae, linux-rockchip@lists.infradead.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044708_796658_A2192F6A 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

>
> As this is untested and changes more behaviour than Arina's patch,
> I'd suggest taking hers as the fix for stable. Once the board arrives,
> I'll test her patch first and then send this as a proper patch on top.
>

I received the ArmSoM Sige5 board two days ago. After setting up the
testing environment,
I tested the patch on the board running Linux 7.4-rc6.

Before the patch, HCLK remained enabled even when the device was
runtime suspended,
so the clock state was not consistent with the runtime PM status.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        1       2        0
198000000   0          0     50000      Y
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------


With the patch, HCLK is disabled when the device is runtime suspended
and enabled during playback.

-------------------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$
user@debian-rockchip-sige5-rk3576:~$ cat
/sys/bus/platform/devices/2a610000.sai/power/runtime_status
suspended
user@debian-rockchip-sige5-rk3576:~$ sudo cat
/sys/kernel/debug/clk/clk_summary | grep hclk_sai1
[sudo] password for user:
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
--------------------------------------------------------------------------------------------------------------------------------------------------

The SAI has two clocks: HCLK and MCLK. MCLK appears to be shared with
other devices,
so I could not reliably verify its runtime PM behavior.

--------------------------------------------------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:/sys/bus/platform/drivers/rockchip-sai$
sudo cat /sys/kernel/debug/clk/clk_summary | grep -Ei
'hclk_sai1|mclk_sai1'
                hclk_sai1_8ch        0       1        0
198000000   0          0     50000      N
2a610000.sai                    hclk
                mclk_sai1_8ch_src    1       1        0
12288000    0          0     50000      Y                  deviceless
                    no_connection_id
                   mclk_sai1_8ch     1       2        0
12288000    0          0     50000      Y
2a610000.sai                    mclk
                         mclk_sai1_to_io 1       1        0
12288000    0          0     50000      Y
3-0010                          no_connection_id
---------------------------------------------------------------------------------------------------------------------------------------


Playback through the onboard ES8388 codec works as expected. Unbind
and bind testing did
not reveal any clock count issues, although the sound card reported a
CPU DAI (null) not registered
warning after rebinding.

---------------------------------------------------------------------------------------------
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/unbind
[sudo] password for user:
2a610000.sai
user@debian-rockchip-sige5-rk3576:~$ echo 2a610000.sai | sudo tee
/sys/bus/platform/drivers/rockchip-sai/bind
2a610000.sai
[ 1918.389672] asoc-simple-card es8388-sound: ASoC: CPU DAI (null) not
registered
user@debian-rockchip-sige5-rk3576:~$
---------------------------------------------------------------------------------------------

One limitation is that I could not build the kernel with CONFIG_PM=n,
so I was unable to test this configuration.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>

Best regards,
Phuc

