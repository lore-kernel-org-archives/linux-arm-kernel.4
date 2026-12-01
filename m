Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o8vapEfI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTF2iTcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KRIo37vU5LDa3GaDdop35Ye5VQ7+xkVF0xJV4EQUyJc=; b=o8vapEfIDb7xKs
	0PZ2VXO0ynmnnyQ/dOGPyO9HJSASuYrg+/Yuk0z7ZbB0UetWxh5At7vNaszHdngB8+nOGhFjnW4UM
	3dbTh4lZh4f5V1l8orrW8anF3aCMLq5wwKGW6zf9Waz6RdmM7JJHOKX4buXr289enZZ9kwACAzG35
	PzcqMtX6TveVazCn7BThUCjPZLuCmFGCS4ezQkdnszcMeD6g1SRHkjnBwdnGgaJ2uUKlMYbttpw/A
	rWrJfCxEhZ7mqRWCw5eCKK2VXy+BDAqpaQFXZv7Rj4soAHM17teEZMoX4sQ2/Omgv6LsvAq4jEnUJ
	TQRdI7aGr2vtbTTwElfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFo-00000008K6f-3SdC;
	Tue, 01 Dec 2026 13:50:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFm-00000008K41-02Gy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:50:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 162086206E;
	Tue,  1 Dec 2026 13:50:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8D1F0089B;
	Tue,  1 Dec 2026 13:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133040;
	bh=KRIo37vU5LDa3GaDdop35Ye5VQ7+xkVF0xJV4EQUyJc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KTF2iTcVmFdJqFqiMQzmhcaEoqEz81OLFoQvViN+LKGADh1oYtW9r5xpx/gw1vv+W
	 +C91MLDgTD1HItgkMY3ea8DJALrgUZv/haF3ig2hV7wA2/0F6VMqnnHbaPvCSX5Pbr
	 7xs/M+TkTEr2ns3NDhjQKhG7QyefpoxkplM/BAq9ld++dDvaBFT7s/MZuVP58dTZKJ
	 f/VsLs0NJmDOUcZEM3nEpbszzcT06juoNLfau8Q0oCW5d0KKTTzfWQ91u9ceKJzZwq
	 B3JD1tsiuhplKM4oaZdJkDulh8RzP1bFSvGvgjwTLxotn6tTp6L4q2iOA1SePO0zl5
	 fBQsh7ENVoPkg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id D463F198003A;
	Tue,  1 Dec 2026 08:50:37 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 08:50:37 -0500
X-ME-Sender: <xms:q9AOawy2PKVWeCBCIxBcaEj38_DEFPJAHXPKLbVGv2RbU-bbWW5TsQ>
    <xme:q9AOa_EeB_2YnLn0JOq2z3pfwx7NnkI81J9E1bqFZwxJujc0rW6bn8QHoQZZk25Xb
    nmZivuA-4VV97-XNc17jGmJz0CeDM2arePZlKQe_ASWq2nZ8mFCnkw>
X-ME-Proxy-Cause: dmFkZTFV5PTmfcAf5ixvgI6Oqp0XYPg0LNHwVtAEMyewWOTTzb7Ik2hAyO6laAPUGwyu5x
    fZOw0jcFmiBcXHXIvVl4qi7KbqjmVjiHivVLNcFr3che0feiE4SDmDE/upNCo//9zstCZF
    v2FtlDDEwlX8lQ08NK1+KDOWX64gpCSEthKwEWj6rHxUyH5fvo4Rb2WnM8aFcFpPm45OV8
    mEoU+CI4xn8lZuEMPa8f86UnvsZuGRoQurIHkIGVZ5tvjwssiqscfeA/7id/bRNLxeLqvn
    FBU6lqBXrNQm+IIP9MR89yvOT++caYJFkBm1EuYkj8S4nN53r4K+EB/m5kJeGcJ6Zq+8qW
    SNTz0AAJWE5HeZS6PIMQebWkPDJJXP45Qlzc5ngmyetaSFBYIgFrRBcokP5ayi8wbE1zOd
    GxUP+v2G5ZxfLVnfENu8EF9Dlwmv9uoHfpAT3HJVBMUObOffpm6Tlgb/XQWhvg5NHaDM2z
    XUGoj7QG0vg88pjcVLxy8y4OB+cHxfd/HWGGxve55trtxxFNdXjq3tjZs4aqvKhBc/uz5H
    e2gTAcLnFDZ8JGHqdJkOnq1WOyupsRCbMLWFqZI/XJomIIn054TRQIzKtu+0udR13IE6zj
    tCV0+hZthA/LRfS13T+SNRPOrPgXoCrTIQ514wnp9TjVm5csUttQ7Llmi7LA
X-ME-Proxy: <xmx:rdAOa2aJY7rRA3JkPkDR08gjfbfFA3CLaRrqjMuxcGBJPxZAIRdToA>
    <xmx:rdAOazeEKDr4aS_j_PNUobeAohfODGvb7aLWPaDEthNmPBF8iz3vtw>
    <xmx:rdAOaw0RmDLh_spzMIRGbzDCTITmgmwssRoqaSXLjUpo14iYHuLfyQ>
    <xmx:rdAOa6LrdbZYJ6ie1mzqt8SjHoo0eD2qIyOj9S-GgzM8DeF1_iJvBg>
    <xmx:rdAOa_GdzeoUSqViWOcsS425yifpAB-LAgjPLmdyJMlRE8di1NYGx1Bn>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4AA72F80093; Tue,  1 Dec 2026 08:50:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 14:50:15 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Ard Biesheuvel" <ardb+git@google.com>
Cc: linux-arm-kernel@lists.infradead.org, "Will Deacon" <will@kernel.org>,
 llvm@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "kernel test robot" <lkp@intel.com>
Message-Id: <638a6732-47e1-4efd-868d-53e13eaec4ec@app.fastmail.com>
In-Reply-To: <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
 <aw7IrcvlNbqt9Lem@arm.com>
 <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Tue, 1 Dec 2026, at 14:29, Ard Biesheuvel wrote:
> On Tue, 1 Dec 2026, at 14:17, Catalin Marinas wrote:
>> Hi Ard,
>>
>> On Mon, Nov 30, 2026 at 06:51:22PM +0100, Ard Biesheuvel wrote:
>>> From: Ard Biesheuvel <ardb@kernel.org>
>>> 
>>> LLD occasionally errors out with a mysterious 'assignment to symbol foo
>>> does not converge', usually with a 16k page size kernel config.
>>> 
>>> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
>>> macro using a preliminary value for _end that is below KIMAGE_VADDR,
>>> resulting in the difference to become negative. Subsequent passes
>>> usually recover from this, but not always, hence the config-dependent
>>> error.
>>> 
>>> So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
>>> address is smaller than or equal to the start address. This never
>>> occurs on the linker passes that matter, but prevents the iterative
>>> algorithm that LLD implements from diverging.
>>> 
>>> This reverts commit dc0a08394804 ("arm64: Work around convergence
>>> issue with LLD linker"), which is superseded by this change.
>>> 
>>> Reported-by: kernel test robot <lkp@intel.com>
>>> Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
>>
>> Is this happening with your efi-zboot-elf branch only or mainline as
>> well? If the latter, we'd need a Fixes tag and cc stable. I'm not sure
>> what Arnd tested on.
>>
>> Your branch moves the INIT_IDMAP_DIR_SIZE and INIT_DIR_SIZE reservations
>> inside the sections and they depend on _end. IIUC, they become part of
>> the section size and moving '.' backwards is an error. I found another
>> report on your branch, not sure it's related but it looks like it's
>> caused by wrapped values:
>>
>> https://lore.kernel.org/all/20261120005637.8iy6yHZU-lkp@intel.com/
>>
>
> That just happens to be the branch where it was found this time, but
> it is not related to any of those changes.
>
> Arnd's testing should be entirely unrelated to any of this.
>

I double checked: the randconfig from the linked report fails in a
similar way with v7.4-rc1 (but on a different symbol)

ld.lld-22: error: address (0xfffffff882fb4000) of section '.init.data' does not converge
ld.lld-22: error: assignment to symbol __init_end does not converge



